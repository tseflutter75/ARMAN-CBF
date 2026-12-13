class Urls {
  static const _baseUrl = "https://arman-feed.agapl-cbf.space/api"; // ACI

  static const loginUrl = "$_baseUrl/auth/login";
  static const updatePasswordUrl = "$_baseUrl/password/update";

  // individual get api drop dwon
  static const employeefromUrl = "$_baseUrl/employees";

  // Dashboard
  static const dealerWiseStatusUrl =
      "$_baseUrl/report/dealer-wise-birds-status";
  static const dealerWiseLiveBirdsUrl =
      "$_baseUrl/report/dealer-wise-live-birds";

  static const openMasterBatchUrl =
      "$_baseUrl/report/dealer-wise-open-master-batch";

  // home screen
  static const savepostattendancetUrl = "$_baseUrl/attendance-store";
  static const phonebookUrl = "$_baseUrl/phone-book";
  static const jobcardUrl = "$_baseUrl/job-card";
  static const calendarUrl = "$_baseUrl/calendar";
  static const noticesUrl = "$_baseUrl/notices";
  static const noticesNotificationUrl = "$_baseUrl/notice-notifications";
  static const attendanceReportUrl = "$_baseUrl/daily-attendance-report";

  // leaveinfo
  static const leavetypefromUrl = "$_baseUrl/leave-types";
  static const leaveHistoryUrl = "$_baseUrl/leave-history";
  static const leaveBalanceUrl = "$_baseUrl/leave-balance";
  static const leaveRequestUrl = "$_baseUrl/leave-store";
  static updateleaveRequestUrl(String id) => "$_baseUrl/leave/edit/$id";
  static deleteleaveRequestUrl(String id) => "$_baseUrl/leave/delete/$id";
  static const leaveCategoryUrl = "$_baseUrl/leave-category-list";

  // visit
  static const visitcustomerUrl = "$_baseUrl/customer/store";
  static const visittranspotUrl = "$_baseUrl/vehicles";
  static const clientfromUrl = "$_baseUrl/client-list";
  static const farmShedListUrl = "$_baseUrl/farm-list";

  static const purposefromUrl = "$_baseUrl/visit-purpose-list";
  static const visitstoreUrl = "$_baseUrl/visit/store";
  static const visitpendingUrl = "$_baseUrl/visit/pending";
  static const visithistoryUrl = "$_baseUrl/visit/history";
  static const conveyanceUrl = "$_baseUrl/conveyance-list";
  static const sentbillApprovalUrl = "$_baseUrl/send-for-approval";

  static visitUpdateUrl(String id) => "$_baseUrl/visit/update/$id";

  static visitstartUrl(String id) => "$_baseUrl/visit/start/$id";
  static visitreachUrl(String id) => "$_baseUrl/visit/reach/$id";
  static visitcompleteUrl(String id) => "$_baseUrl/visit/complete/$id";

  static const visitspotstoreUrl = "$_baseUrl/visit/spot/store";
  static visitSpotUpdateUrl(String id) => "$_baseUrl/visit/spot/update/$id";
  static visitSpotGetUrl(String id) => "$_baseUrl/visit/show/$id";

  // task
  static const taskEntryUrl = "$_baseUrl/task/store";
  static const taskViewUrl = "$_baseUrl/task/store";

  // flock activity
  static const farmShedFlockListUrl = "$_baseUrl/cf-flock";
  static farmShedDetailsUrl(String id) => "$_baseUrl/cf-flock/$id";
  static const causeOfDeadUrl = "$_baseUrl/lookup-value/COD";
  static issueItemURL(String flockId, String itemId) =>
      "$_baseUrl/items-by-flock/$flockId/$itemId";
  static const flockEntryUrl = "$_baseUrl/cf-daily-flock-activity/store";
  static const dailyActivityListUrl = "$_baseUrl/cf-daily-flock-activity";

  static dailyActivitySingleViewUrl(String id) =>
      "$_baseUrl/cf-daily-flock-activity/show/$id";

  static dailyActivityEditSingleViewUrl(String id) =>
      "$_baseUrl/cf-daily-flock-activity/edit/$id";

  static flockUpdateUrl(String id) =>
      "$_baseUrl/cf-daily-flock-activity/update/$id";

  // report
  static const contractFarmReportListUrl = "$_baseUrl/farm-shed-report-list";
  static activeFarmZonesDetailsUrl(String id) =>
      "$_baseUrl/doc-type/$id"; // doctype
  static reportByZoneListUrl(String zid, String tid) =>
      "$_baseUrl/flock-report-by-zone/$zid/$tid";

  static const mortalityRatioList = "$_baseUrl/mortality-ratio";
  static deathActivityListUrl(String zoneId) =>
      "$_baseUrl/death-activity/$zoneId";

  static const flockReportByFlockEntryUrl = "$_baseUrl/flock-report-by-flocks";
  static deathActivityByFlockListUrl(String flockId) =>
      "$_baseUrl/death-activity-by-flock/$flockId";

  // farm info
  static const dealerListUrl = "$_baseUrl/farm-info/create";
  static const farmEntryUrl = "$_baseUrl/farm-info/store";
  static const farmInfoListUrl = "$_baseUrl/farm-info";

  static farmEditDataShow(String farmId) => "$_baseUrl/farm-info/edit/$farmId";
  static farmEditApi(String farmId) => "$_baseUrl/farm-info/update/$farmId";
  static farmSingleViewShow(String farmId) =>
      "$_baseUrl/farm-info/show/$farmId";

  // shed
  static const shedInfoCreateUrl = "$_baseUrl/shed-info/create";
  static const shedEntryUrl = "$_baseUrl/shed-info/store";
  static const shedInfoListUrl = "$_baseUrl/shed-info";
  static shedEditDataShow(String shedId) => "$_baseUrl/shed-info/edit/$shedId";
  static shedEditApi(String shedId) => "$_baseUrl/shed-info/update/$shedId";

  static shedSingleViewShow(String shedId) =>
      "$_baseUrl/shed-info/show/$shedId";

  // farm batch
  static const batchInfoCreateUrl = "$_baseUrl/batch-info/create";

  // static const batchInfoCreateGCUrl = "$_baseUrl/batch-info/gc-create";

  static batchInfoCreateGetFarmerUrl(String farmId, String mid) =>
      "$_baseUrl/batch-info/get-farmer?farm_id=$farmId&master_batch_id=$mid";

  static batchInfoCreateGetNextBatchNoUrl(String farmerId, String mid) =>
      "$_baseUrl/batch-info/get-next-batch-no?farmer_id=$farmerId&master_batch_id=$mid";

  static batchInfoCreateGetNextBatchNoEditUrl(String farmerId, String mid) =>
      "$_baseUrl/batch-info/get-next-batch-no-edit?farmer_id=$farmerId&master_batch_id=$mid";

  static const batchEntryUrl = "$_baseUrl/batch-info/store";
  static const batchInfoListUrl = "$_baseUrl/batch-info";
  // static const batchInfoListGCUrl = "$_baseUrl/batch-info/gc";

  static batchEditDataShow(String flockId) =>
      "$_baseUrl/batch-info/edit/$flockId";

  // static GCbatchEditDataShow(String flockId) =>
  //     "$_baseUrl/batch-info/gc-edit/$flockId";

  static batchEditApi(String flockId) => "$_baseUrl/batch-info/update/$flockId";
  static batchSingleViewShow(String batchId) =>
      "$_baseUrl/batch-info/show/$batchId";

  // feed issue
  static const feedIssueCreateUrl = "$_baseUrl/feed-issue/create";

  static feedIssueItemByBranch(String batchId) =>
      "$_baseUrl/feed-issue/item-by-branch?branch_id=$batchId";

  static const feedIssueEntryUrl = "$_baseUrl/feed-issue/store";

  static const feedIssueListUrl = "$_baseUrl/feed-issue";

  static feedIssueEditDataShow(String issueId) =>
      "$_baseUrl/feed-issue/edit/$issueId";
  static feedIssueEditApi(String issueId) =>
      "$_baseUrl/feed-issue/update/$issueId";
  static feedIssueSingleViewShow(String issueId) =>
      "$_baseUrl/feed-issue/show/$issueId";

  // feed return
  static const feedReturnCreateUrl = "$_baseUrl/feed-return/create";

  static feedReturnItemByBranch(String batchId) =>
      "$_baseUrl/feed-return/details-by-flock?flock_id=$batchId";
  static const feedReturnEntryUrl = "$_baseUrl/feed-return/store";

  static const feedReturnListUrl = "$_baseUrl/feed-return";

  static feedReturnEditDataShow(String returnId) =>
      "$_baseUrl/feed-return/edit/$returnId";
  static feedReturnEditApi(String returnId) =>
      "$_baseUrl/feed-return/update/$returnId";
  static feedReturnSingleViewShow(String returnId) =>
      "$_baseUrl/feed-return/show/$returnId";

  // feed receive
  static const feedReceiveCreateUrl = "$_baseUrl/feed-receive/create";
  static const feedReceiveEntryUrl = "$_baseUrl/feed-receive/store";

  static const feedReceiveListUrl = "$_baseUrl/feed-receive";

  // static feedReceiveMasterBatchListUrl(String dealerId) =>
  //     "$_baseUrl/feed-receive/master-batch-by-dealer?cluster_id=$dealerId";

  static feedReceiveEditDataShow(String issueId) =>
      "$_baseUrl/feed-receive/edit/$issueId";
  static feedReceiveEditApi(String issueId) =>
      "$_baseUrl/feed-receive/update/$issueId";
  static feedReceiveSingleViewShow(String issueId) =>
      "$_baseUrl/feed-receive/show/$issueId";

  // sales - flock
  static const birdConditionUrl = "$_baseUrl/lookup-value/BC";

  // daily flock sales
  static const dailyFlockSalesCreateUrl = "$_baseUrl/daily-flock-sale/create";
  static farmShedDetailsSalesUrl(String id) =>
      "$_baseUrl/daily-flock-sale/total-live-birds/$id";
  static const flockSalesEntryUrl = "$_baseUrl/daily-flock-sale/store";
  static const dailySalesFlockListUrl = "$_baseUrl/daily-flock-sale";
  static salesFlockSingleViewUrl(String id) =>
      "$_baseUrl/daily-flock-sale/show/$id";
  static salesFlockEditableData(String Id) =>
      "$_baseUrl/daily-flock-sale/edit/$Id";
  static salesFlockUpdateUrl(String id) =>
      "$_baseUrl/daily-flock-sale/update/$id";

  // reject bird
  static const rejectBirdCreateUrl = "$_baseUrl/reject-bird-info/create";
  static const rejectBirdEntryUrl = "$_baseUrl/reject-bird-info/store";
  static const rejectBirdListUrl = "$_baseUrl/reject-bird-info";
  static rejectBirdEditableData(String Id) =>
      "$_baseUrl/reject-bird-info/edit/$Id";
  static rejectBirdUpdateApi(String Id) =>
      "$_baseUrl/reject-bird-info/update/$Id";
  static rejectBirdSingleViewApi(String Id) =>
      "$_baseUrl/reject-bird-info/show/$Id";

  // master batch
  static const masterBatchCreateUrl = "$_baseUrl/master-batch-info/create";
  static const masterBatchEntryUrl = "$_baseUrl/master-batch-info/store";
  static const masterBatchListUrl = "$_baseUrl/master-batch-info";
  static masterBatchEditableData(String Id) =>
      "$_baseUrl/master-batch-info/edit/$Id";

  static masterBatchUpdateApi(String Id) =>
      "$_baseUrl/master-batch-info/update/$Id";

  static masterBatchSingleViewApi(String Id) =>
      "$_baseUrl/master-batch-info/show/$Id";

  static masterBatchDeleteApi(String Id) =>
      "$_baseUrl/master-batch-info/delete/$Id";

  static masterBatchTypeConditionUrl(String sId) =>
      "$_baseUrl/master-batch-info/standard-data/$sId";

  // sales collection
  static const salesCollectionCreateUrl = "$_baseUrl/sales-collection/create";
  static const salesCollectionEntryUrl = "$_baseUrl/sales-collection/store";
  static const salesCollectionListUrl = "$_baseUrl/sales-collection";
  static salesCollectionEditableData(String Id) =>
      "$_baseUrl/sales-collection/edit/$Id";
  static salesCollectionUpdateApi(String Id) =>
      "$_baseUrl/sales-collection/update/$Id";
  static salesCollectionSingleViewApi(String Id) =>
      "$_baseUrl/sales-collection/show/$Id";
  static salesCollectionDeleteApi(String Id) =>
      "$_baseUrl/sales-collection/delete/$Id";

  static const salesCollectionListMultiselectApiUrl =
      "$_baseUrl/sales-collection/bulk-status-update";
}
