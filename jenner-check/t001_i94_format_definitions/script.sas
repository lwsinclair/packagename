/* Format definitions adapted from format/format.sas
   - Removed Java-style 'package' declaration (not valid SAS)
   - Formats stored in WORK (default) catalog instead of external library
   - Defines I94 immigration lookup codes: country, port of entry, mode, state
*/

proc format;

/* I94CIT & I94RES - country codes */
  value i94cntyl
   582 =  'MEXICO Air Sea, and Not Reported (I-94, no land arrivals)'
   236 =  'AFGHANISTAN'
   101 =  'ALBANIA'
   316 =  'ALGERIA'
   689 =  'BRAZIL'
   245 =  'CHINA, PRC'
   112 =  'GERMANY'
   117 =  'ITALY'
   209 =  'JAPAN'
   276 =  'SOUTH KOREA'
   135 =  'UNITED KINGDOM'
   583 =  'INVALID: UNITED STATES'
   999 =  'INVALID: UNKNOWN'
  ;

/* I94PORT - port of entry codes */
  value $i94prtl
   'ATL' = 'ATLANTA, GA           '
   'BOS' = 'BOSTON, MA            '
   'CHI' = 'CHICAGO, IL           '
   'LOS' = 'LOS ANGELES, CA       '
   'MIA' = 'MIAMI, FL             '
   'NYC' = 'NEW YORK, NY          '
   'SFR' = 'SAN FRANCISCO, CA     '
   'SEA' = 'SEATTLE, WA           '
   'XXX' = 'NOT REPORTED/UNKNOWN  '
   '888' = 'UNIDENTIFED AIR / SEAPORT'
  ;

/* I94MODE - transportation mode */
value i94model
    1 = 'Air'
    2 = 'Sea'
    3 = 'Land'
    9 = 'Not reported' ;

/* I94ADDR - US state codes */
value i94addrl
    'AL'='ALABAMA'
    'AK'='ALASKA'
    'AZ'='ARIZONA'
    'CA'='CALIFORNIA'
    'FL'='FLORIDA'
    'GA'='GEORGIA'
    'IL'='ILLINOIS'
    'NY'='NEW YORK'
    'TX'='TEXAS'
    'WA'='WASHINGTON'
    '99'='All Other Codes' ;

run;

/* Demonstrate the formats with a small sample dataset */
data i94_sample;
  input i94cit i94port $ i94mode i94addr $;
  label i94cit   = 'Country of Citizenship'
        i94port  = 'Port of Entry'
        i94mode  = 'Mode of Travel'
        i94addr  = 'US State of Residence';
  cit_label  = put(i94cit, i94cntyl.);
  port_label = put(i94port, $i94prtl.);
  mode_label = put(i94mode, i94model.);
  addr_label = put(i94addr, i94addrl.);
  datalines;
209 ATL 1 GA
689 MIA 2 FL
135 NYC 1 NY
117 BOS 1 MA
112 CHI 1 IL
276 SEA 1 WA
582 LOS 3 CA
245 SFR 1 NY
999 XXX 9 99
;
run;

proc print data=i94_sample label noobs;
  var cit_label port_label mode_label addr_label;
  title 'I94 Immigration Format Demonstration';
run;

proc freq data=i94_sample;
  tables mode_label / nocum;
  title 'Arrivals by Mode of Transport';
run;
