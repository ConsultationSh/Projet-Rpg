000100241210     D TimeDelay       S               Z
000200241210     D DelayMinute     S              2S 0 INZ(50)
000300241210     D WaitTime        S               Z
000400241210     D ZNHRDE          S              2S 0 INZ(1)
000500240325      /FREE
000600241210
000700261021
000701261021       DCL-S x ZONED(5:0);
000702261021                 TimeDelay  = %timestamp() + %MINUTES(DelayMinute);
000800241210                 WaitTime   = TimeDelay    + %HOURS(ZNHRDE);
000900261020                 waitTime   = %timestamp() + %MINUTES(DelayMinute);
000901261021                 x = %subdt(%date:*DAYS);
000902261021
000903261021
000904261021
001000241210
001100240325
001200240325                 *INLR = *ON ;
001200224325                  // TEST VERSION BRANCH CHG001
001300240325       /END-FREE
