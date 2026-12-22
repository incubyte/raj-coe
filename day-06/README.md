# Day 6 – Reading & Reviewing Real Rails Code

## What I learned

Today I explored the Maybe Rails application to understand how a real Rails codebase is structured. Instead of looking at individual classes in isolation, I followed a user action through the application, starting from the route and moving through the controller, models, concerns and background jobs.

I focused on understanding how responsibilities are divided between different parts of the application and how Rails features help keep the code organised.

Some concepts I explored:

- **Delegated Types:** Allowing different models to share common attributes while keeping their specific data and behaviour separate.
- **ActiveSupport::Concern:** Extracting reusable model and controller behaviour into modules.
- **Polymorphic Associations:** Allowing one model to associate with different model types.
- **Background Jobs:** Running time-consuming operations outside the normal HTTP request cycle.
- **State Machines:** Defining valid states and transitions for an object.
- **Service Objects:** Moving specific business operations into separate classes.

---

## 1. Tracing a transaction creation request

I selected the transaction creation flow and started by looking at the Rails routes.

The relevant route is:

```ruby
POST /transactions
```

It maps to:

[`config/routes.rb`](maybe/config/routes.rb)

```ruby
TransactionsController#create
```

### Step 1: Controller handles the request

Inside [`TransactionsController`](maybe/app/controllers/transactions_controller.rb), the application first finds an account belonging to the current family.

```ruby
account = Current.family.accounts.find(params.dig(:entry, :account_id))
```

Using `Current.family.accounts` ensures that the account is searched within the current user's family rather than searching all accounts.

Next, it builds an Entry:

```ruby
@entry = account.entries.new(entry_params)
```

The controller doesn't directly create a Transaction. It creates an Entry and passes the permitted parameters to it.

This is because the application uses Entry as a common model for different types of financial records.

### Step 2: Saving the Entry

```ruby
if @entry.save
```

If the Entry saves successfully, the application performs a few additional operations:

```ruby
@entry.sync_account_later
@entry.lock_saved_attributes!
@entry.transaction.lock_attr!(:tag_ids) if @entry.transaction.tags.any?
```

The first call schedules account synchronisation. The other calls handle saved attribute locking and protect tag associations where applicable.

The controller then sets a success message and responds according to the request format:

- HTML requests redirect back to the account page.
- Turbo Stream requests use a Turbo Stream redirect.

If saving fails, the application renders the new transaction form again with HTTP status `422 Unprocessable Entity`.

This keeps validation failures within the normal form flow.

### Step 3: Entry and Transaction models

The [`Entry`](maybe/app/models/entry.rb) model contains information shared by different financial records, such as:

- Name
- Date
- Amount
- Currency
- Account

It uses delegated types:

```ruby
delegated_type :entryable, types: Entryable::TYPES, dependent: :destroy
```

The [`Transaction`](maybe/app/models/transaction.rb) model handles transaction-specific information, including:

- Category
- Merchant
- Tags
- Transaction kind

The [`Entryable`](maybe/app/models/entryable.rb) concern defines the supported types:

```ruby
TYPES = %w[Valuation Transaction Trade]
```

It also provides shared associations and query scopes to the models that include it.

---

## 2. Understanding account synchronisation

After a transaction is saved, the controller calls:

```ruby
@entry.sync_account_later
```

Inside the Entry model, this eventually calls:

```ruby
account.sync_later
```

The [`Account`](maybe/app/models/account.rb) model includes the `Syncable` concern:

```ruby
include AASM, Syncable, Monetizable, Chartable, Linkable, Enrichable, Anchorable, Reconcileable
```

This means Account gets the synchronisation methods from the Syncable module.

### How Syncable works

The [`Syncable`](maybe/app/models/concerns/syncable.rb) concern provides the `sync_later` method.

It checks whether an incomplete synchronisation already exists for the account.

- If one exists, it reuses that sync and expands its date range when necessary.
- If one doesn't exist, it creates a new Sync record and schedules a background job.

The method uses a database transaction and `with_lock` to protect this operation from concurrent requests creating duplicate incomplete syncs.

The job is scheduled using:

```ruby
SyncJob.perform_later(sync)
```

This means the application doesn't need to wait for the entire synchronisation process before responding to the user's transaction creation request.

---

## 3. Understanding the background job flow

### SyncJob

[`SyncJob`](maybe/app/jobs/sync_job.rb)

```ruby
class SyncJob < ApplicationJob
  queue_as :high_priority

  def perform(sync)
    sync.perform
  end
end
```

SyncJob is responsible for executing the synchronisation in the background. It delegates the actual work to the Sync model.

### Sync model

[`Sync`](maybe/app/models/sync.rb) manages the lifecycle of a synchronisation.

It uses AASM to define states such as:

- Pending
- Syncing
- Completed
- Failed
- Stale

It also defines events that control transitions between these states.

The `perform` method starts the sync, calls the associated object's synchronisation logic and handles failures.

This is useful because synchronisation can involve multiple operations, and the application needs to track whether the process is still running, completed or failed.

### Account::Syncer

The Syncable concern delegates account-specific work to:

[`Account::Syncer`](maybe/app/models/account/syncer.rb)

```ruby
Account::Syncer.new(account)
```

The Account Syncer keeps the actual synchronisation operations outside the Account model.

Its main responsibilities include:

1. Importing market data.
2. Materialising account balances.
3. Performing post-sync processing.

For balance materialisation, it selects a strategy based on whether the account is linked.

After the sync, it also triggers automatic transfer matching for the family.

I liked this separation because the Sync model manages the sync lifecycle, while Account::Syncer handles what actually needs to happen for an account.

---

## 4. Complete transaction creation flow

The following diagram shows the request flow and the background synchronisation flow separately.

```text
                  USER
                    |
                    v
             POST /transactions
                    |
                    v
        TransactionsController#create
                    |
                    v
          Find account for Current.family
                    |
                    v
             Build Entry record
                    |
                    v
                Entry#save
                    |
             +------+------+
             |             |
             v             v
          Failure        Success
             |             |
             v             v
         Render form   sync_account_later
          HTTP 422          |
                            v
                       account.sync_later
                            |
                            v
                     Syncable concern
                            |
                            v
                   Find or create Sync
                            |
                            v
                 SyncJob.perform_later
                            |
                            v
                      SyncJob#perform
                            |
                            v
                       Sync#perform
                            |
                            v
                    Account::Syncer
                            |
                 +----------+----------+
                 |                     |
                 v                     v
          Import market data    Materialise balances
                 |                     |
                 +----------+----------+
                            |
                            v
                    Post-sync processing
                            |
                            v
                    Auto-match transfers


        ORIGINAL HTTP REQUEST RESPONSE
                    |
             +------+------+
             |             |
             v             v
            HTML       Turbo Stream
             |             |
             v             v
          Redirect      Redirect
```

The important distinction is that the background job is scheduled after the Entry is saved. The original HTTP request can return its response without waiting for account synchronisation to finish.

---

## 5. Rails patterns I explored

While following this flow, I came across several Rails features that were new or interesting to me.

| Pattern | Where I found it | What I understood |
|---|---|---|
| Delegated Types | Entry and Account | Keeps common attributes in one model and delegates specialised data to other models. |
| ActiveSupport::Concern | Entryable and Syncable | Helps organise reusable behaviour into modules. |
| Polymorphic Associations | Entryable and Syncable | Allows an association to work with different model types. |
| Background Jobs | SyncJob | Runs longer operations asynchronously. |
| State Machines | Sync and Account | Controls valid state transitions. |
| Service Objects | Account::Syncer | Keeps specific business operations outside the main model. |

---

## 6. Unfamiliar Rails pattern: Delegated Types

Delegated Types was one of the most interesting patterns I explored today.

Before looking at this code, I was more familiar with normal associations such as `belongs_to` and `has_many`.

Here, Entry uses:

```ruby
delegated_type :entryable, types: Entryable::TYPES, dependent: :destroy
```

The application has three entryable types:

- Transaction
- Valuation
- Trade

Each type has its own model and responsibilities, but all of them share common information through Entry.

For example:

- Entry stores the amount, date, name and currency.
- Transaction stores category, merchant and tags.
- Valuation and Trade can keep their own type-specific information.

This gives the application a common interface for working with different financial records without combining all their attributes into one large model.

My main takeaway is that Delegated Types provide a useful alternative when several related models share common data but have different responsibilities.

---

## 7. What stood out to me

The biggest learning from this exercise was understanding how different Rails components work together in a real application.

Initially, looking at individual models and concerns made the codebase feel quite large. Following one user action made it easier to understand the relationships.

A few things that stood out:

- The controller doesn't contain the entire business workflow.
- Entry and Transaction have separate responsibilities.
- Concerns provide reusable behaviour without making the models unnecessarily large.
- Background jobs keep longer operations outside the request cycle.
- The Sync model tracks the lifecycle, while Account::Syncer performs account-specific work.
- Delegated Types help organise different financial record types around a shared model.

Overall, this exercise helped me move beyond understanding individual Rails methods and start understanding how a larger Rails application is structured.

---

## 8. Merged Pull Request Review

**PR:** [#2517 – Data exports](https://github.com/maybe-finance/maybe/pull/2517)

### Files reviewed

- [FamilyExportsController](maybe/app/controllers/family_exports_controller.rb)
- [FamilyDataExportJob](maybe/app/jobs/family_data_export_job.rb)
- [Family::DataExporter](maybe/app/models/family/data_exporter.rb)
- [FamilyExport](maybe/app/models/family_export.rb)

### What does this PR do?

This PR introduces a data export feature that allows users to export their family data.

The export includes accounts, transactions, trades and categories in CSV format, along with a combined NDJSON file. These files are packaged into a ZIP archive.

The implementation uses a background job so that the user doesn't have to wait for the complete export during the HTTP request.

### Two strengths

**1. Good separation of responsibilities**

I like how the implementation separates the export workflow into different classes.

- `FamilyExportsController` handles the HTTP requests.
- `FamilyDataExportJob` manages background execution.
- `Family::DataExporter` handles generating the export files.
- `FamilyExport` tracks the export status and attached file.

This makes each class easier to understand and keeps the controller from becoming responsible for the entire export process.

**2. Family-level data scoping and efficient queries**

I noticed that the exporter uses associations such as `@family.accounts` and `@family.transactions` instead of querying all records globally.

It also uses `includes` to preload associated records and `find_each` to process records in batches.

I like these decisions because they help keep the export restricted to the correct family and reduce unnecessary database queries and memory usage when iterating through records.

### Two questions

**1. Memory usage for large exports**

In `generate_export`, the ZIP file is created using `Zip::OutputStream.write_buffer`. The NDJSON generation also collects all records into a `lines` array before joining them.

Could this consume a significant amount of memory when a family has a large number of transactions and accounts? Would streaming the output or writing it to a temporary file be worth considering?

**2. CSV Formula Injection**

The exporter writes user-provided values such as transaction names and notes directly into CSV files.

What happens if these values start with characters like `=`, `+`, `-` or `@`? Spreadsheet applications such as Excel may interpret these values as formulas when users open the exported CSV.

Do we need to sanitise these values before exporting them?

**Suggestion:** Consider escaping potentially dangerous cell values to prevent CSV formula injection.

I raised this because CSV formatting handles commas, quotes and newlines, but it doesn't automatically protect users from spreadsheet formula injection.

### My takeaway

I liked how this PR uses separate classes to handle the export workflow instead of putting everything into the controller or model.

While reading the code, I also paid attention to how records are queried, how large datasets are processed and how exported data is handled safely.

One thing I learned is that writing code that works for small datasets is not always enough. We should also think about memory usage, query performance and security when building features that process and export user data.

---

## References

- [Maybe Rails Repository](https://github.com/maybe-finance/maybe)
- [PR #2517 – Data exports](https://github.com/maybe-finance/maybe/pull/2517)
- [PR #2517 – Files changed](https://github.com/maybe-finance/maybe/pull/2517/files)