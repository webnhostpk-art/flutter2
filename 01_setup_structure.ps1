# Initializes the project structure for the Distribution ERP system

$root = Get-Location

function Ensure-Directory {
    param(
        [string]$Path
    )
    if (-not (Test-Path -Path $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Ensure-File {
    param(
        [string]$Path,
        [string]$Content
    )
    $directory = Split-Path -Path $Path -Parent
    if ($directory -and -not (Test-Path -Path $directory)) {
        Ensure-Directory -Path $directory
    }

    if (-not (Test-Path -Path $Path)) {
        $Content | Set-Content -Path $Path -Encoding UTF8
    }
    else {
        try {
            $existing = Get-Content -Path $Path -Raw -ErrorAction Stop
        }
        catch {
            $existing = ''
        }

        if ([string]::IsNullOrWhiteSpace($existing)) {
            $Content | Set-Content -Path $Path -Encoding UTF8
        }
    }
}

$directories = @(
    'migrations',
    'backups',
    'exports',
    'logs',
    'public',
    'public/assets',
    'public/assets/css',
    'public/assets/js',
    'public/assets/img',
    'app',
    'app/config',
    'app/core',
    'app/models',
    'app/views',
    'app/views/layouts',
    'app/views/dashboard',
    'app/views/masters',
    'app/views/sales',
    'app/views/purchase',
    'app/views/inventory',
    'app/views/accounts',
    'app/views/hr',
    'app/views/reports',
    'app/views/settings'
)

foreach ($dir in $directories) {
    $fullPath = Join-Path $root $dir
    Ensure-Directory -Path $fullPath
}

$phpPlaceholder = @'
<?php
// TODO: Implement
'@

$htmlPlaceholder = @'
<!-- TODO: Implement -->
'@

$cssPlaceholder = @'
/* TODO: Add styles */
'@

$jsPlaceholder = @'
// TODO: Add scripts
'@

$files = @{
    'index.php' = $phpPlaceholder
    'public/index.php' = $phpPlaceholder
    'public/login.php' = $phpPlaceholder
    'public/logout.php' = $phpPlaceholder
    'app/config/config.php' = $phpPlaceholder
    'app/config/database.php' = $phpPlaceholder
    'app/core/auth.php' = $phpPlaceholder
    'app/core/helpers.php' = $phpPlaceholder
    'app/views/layouts/main.php' = $phpPlaceholder
    'app/views/dashboard/index.php' = $phpPlaceholder
    'app/views/masters/customers_list.php' = $phpPlaceholder
    'app/views/masters/customer_form.php' = $phpPlaceholder
    'app/views/masters/suppliers_list.php' = $phpPlaceholder
    'app/views/masters/supplier_form.php' = $phpPlaceholder
    'app/views/masters/products_list.php' = $phpPlaceholder
    'app/views/masters/product_form.php' = $phpPlaceholder
    'app/views/masters/cities_list.php' = $phpPlaceholder
    'app/views/masters/city_form.php' = $phpPlaceholder
    'app/views/masters/areas_list.php' = $phpPlaceholder
    'app/views/masters/area_form.php' = $phpPlaceholder
    'app/views/masters/salesmen_list.php' = $phpPlaceholder
    'app/views/masters/salesman_form.php' = $phpPlaceholder
    'app/views/masters/units_list.php' = $phpPlaceholder
    'app/views/masters/unit_form.php' = $phpPlaceholder
    'app/views/masters/categories_list.php' = $phpPlaceholder
    'app/views/masters/category_form.php' = $phpPlaceholder
    'app/views/masters/godowns_list.php' = $phpPlaceholder
    'app/views/masters/godown_form.php' = $phpPlaceholder
    'app/views/masters/racks_list.php' = $phpPlaceholder
    'app/views/masters/rack_form.php' = $phpPlaceholder
    'app/views/sales/quotations_list.php' = $phpPlaceholder
    'app/views/sales/quotation_form.php' = $phpPlaceholder
    'app/views/sales/sales_orders_list.php' = $phpPlaceholder
    'app/views/sales/sales_order_form.php' = $phpPlaceholder
    'app/views/sales/invoices_list.php' = $phpPlaceholder
    'app/views/sales/invoice_form.php' = $phpPlaceholder
    'app/views/sales/sales_returns_list.php' = $phpPlaceholder
    'app/views/sales/sales_return_form.php' = $phpPlaceholder
    'app/views/purchase/purchase_invoices_list.php' = $phpPlaceholder
    'app/views/purchase/purchase_invoice_form.php' = $phpPlaceholder
    'app/views/purchase/purchase_returns_list.php' = $phpPlaceholder
    'app/views/purchase/purchase_return_form.php' = $phpPlaceholder
    'app/views/inventory/stock_ledger.php' = $phpPlaceholder
    'app/views/inventory/stock_summary.php' = $phpPlaceholder
    'app/views/inventory/expiry_report.php' = $phpPlaceholder
    'app/views/accounts/chart_of_accounts.php' = $phpPlaceholder
    'app/views/accounts/vouchers_list.php' = $phpPlaceholder
    'app/views/accounts/voucher_form.php' = $phpPlaceholder
    'app/views/accounts/customer_ledger.php' = $phpPlaceholder
    'app/views/accounts/supplier_ledger.php' = $phpPlaceholder
    'app/views/accounts/general_ledger.php' = $phpPlaceholder
    'app/views/accounts/profit_loss.php' = $phpPlaceholder
    'app/views/accounts/cash_received_report.php' = $phpPlaceholder
    'app/views/accounts/cash_paid_report.php' = $phpPlaceholder
    'app/views/accounts/salesman_recovery.php' = $phpPlaceholder
    'app/views/hr/staff_list.php' = $phpPlaceholder
    'app/views/hr/staff_form.php' = $phpPlaceholder
    'app/views/hr/attendance.php' = $phpPlaceholder
    'app/views/hr/salary_process.php' = $phpPlaceholder
    'app/views/hr/salary_slip.php' = $phpPlaceholder
    'app/views/settings/company_settings.php' = $phpPlaceholder
    'app/views/settings/currency_tax_settings.php' = $phpPlaceholder
    'app/views/settings/user_management.php' = $phpPlaceholder
    'app/views/settings/backups.php' = $phpPlaceholder
    'public/assets/css/app.css' = $cssPlaceholder
    'public/assets/js/app.js' = $jsPlaceholder
}

foreach ($entry in $files.GetEnumerator()) {
    $filePath = Join-Path $root $entry.Key
    Ensure-File -Path $filePath -Content $entry.Value
}
