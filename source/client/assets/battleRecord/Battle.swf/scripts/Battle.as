package
{
   import application.controller.BattleFakeBattleData;
   import application.controller.BattlePreloadCommand;
   import application.model.BattleDataProxy;
   import application.view.BattleMediator;
   import application.view.BattleSkinMediator;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import display.grid.BattleGrid;
   import flash.display.Sprite;
   import flash.display.StageAlign;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLVariables;
   import game.data.battle.BattleModuleParams;
   import game.manager.LoggerManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.IModulePart;
   import game.net.BabelTimeSocket;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.utils.DataLoader;
   import sourceManager.SourceManager;
   
   [SWF(width="1260",height="660",backgroundColor="#ffffff",frameRate="30")]
   public class Battle extends UISprite implements IModulePart, IModule
   {
      
      private var _gridLayer:Sprite;
      
      private var _label:Label;
      
      private var _hasIni:Boolean;
      
      private var localTest:Boolean = false;
      
      private var localTestBattleStr:String = "eJzNfQdYVEfX%2FwAXFVAp9l4iahR7j21VTOxiSTRWQBZFaSIgWHdBFEQR0ZhYE0uipipgYmxBo8YYe42S6puqxp6qif87Z%2Fq9dzd%2B5Xn%2B3%2Fs82feyO%2Fe0OXPmN2fOjL5%2BHhUiI5KTY%2B0%2BAz18%2FTwC9eeISdPsSVrGR39EBkbZo%2B3xUfivnatuV4iYlByTEK8tuHa5vV9SQkp8lIaqRSQlDbeTH3y8MAVNyzhwaENgEv1S8%2FDA33rq9L7%2FRP9t57XTZYBCOQ358jcO%2FdGxPG3pkxQx2a7VqBCZEh1tTyItAskf%2FaO0VfV8ktMT7ZqPT1REcoSGMOEjH6zUQEBM%2BOrRcpqHIKx%2FqxOupEsZGhGnE%2Fbxwz9UiYI%2FRmJKntXIHy9ExKbYtcUFwbhBTU2rrS2NJ4%2FetXU%2B8FSmtpa5pht5Lou%2F1e2VlNRnSkxslE8FqqYqzScW0nhYtjxm0bI6Ebem5llb23xuGJcsD1lIlvtWmCyZJZNPBZNAe3xvZmJtTZQGTV1KNxheBGnq4xdWzxUvKN%2FpXmP6Tu9z83drkk3f6X7jSoBzNVTzEIqWLasoLZlS%2BM%2BKWg1P8DXCC7e%2BUt2iNTe7R23NWdJUmL0aN7tzb0NueCSbvS6hZeJD5PfBvwWQJkFaRtvKWu2qWg3MWR8d1B6WPx95M8Ddz9SxXP18IPuybATeZlW9yppPVTKK9I4TRrwUIcxC%2BqeO2Sl162S8XlZYp6yFUy5rzo1zfqBsHZVdpMzOG9itfoqrzTl61dayske757h6Hud4cZ7S8UoAkjUMjIkTQwH4Ev9S%2FOBRbavh51zek3POOBJv7Qkq40ijaUP4cJAVXbC6lVUkWleH8zs9TBnvlJnOhrgTZlbaQ4xba7%2FiQ9jaK%2FlotnY7PrCtf%2BZj3NoryXCvq3e4leg9DXZaW4FTWVse%2FDZrhZ%2FExorIsS%2BAiDcnsvwZMRzIkKcDD%2F7U5zvqCMwHPcEH2TguaxGEZCfJymzufvbI2lqX99mVFoRpI%2BIEnqCIpqEyGiqnSb%2FU8YRxQjrLKANRRZZh1bsNhaMGC0dd7cGlWHiwpeQ5ftH6TBrrZQ4O9UVw0LUnszTEshALp1odB60fP%2Fz%2BoJjQZbkW7ZzL5VoxwMI2GY%2FnSVK5I066TCa%2B8P54TrxgshXxO1FPSNwQcnTi2W%2BluO%2FVjC%2FaScQbe7kjb46hWT96iQ5LsCK%2Ff9wTym72hkXbJgvi4ywN428dtJQuv1pkmP%2FXjOQyrAkDGTJzItSA4qIdUuOKi1ZZC8LUAOOOmgFLuGjF0AUfWcuf8QSTsdhsGFnQXPGD9UOtRhZ7xMY8FaqEZDfTrQm0eroDf4tffdFq9pFg6YZwtRtdwlGJDwUVli2PWbSUJXr902D3Ei25%2F5TRFlZw1FMO8U8CQz2tfsDw0NMSHjbCoVynu2akFVD0%2FC8BRak1cWAFIGydLqJEuIi7xZ24SZ4UKHr%2BHwGKjx8%2FzjQ6b8b1cmb4Ng1k9qO2McR%2BHcssfUeE57W9LJzlOxs3jfNBI3Vqlgkt29hAELJbEPq%2BtyB0uyuNxQLBmvFk3mvPcIrLplhQ%2FLSioHg33kOlZxipWNWFo9zTW15f0FtajqlqiNxYsHfqCUKaBaG3WghC%2B1JlHKV2Tqxw3ADSRJ83GkBn5t4aT32gE%2FhAW6vBoy%2FNYPCoVOMsqObPpfHNRJPGe%2BFX6SZYrPqQYSGGu35DI26P5Y25PT6NENH3tXqGedI8UHVCSxw%2BnFC%2B8CHnW5NENC00ogUz3MOUSqsKSkMFJUd1IdOrAQZKDcF56lpi%2FiWlcVaifSSgm3PneLNkhqkKG%2BvrKoLQbE7o7QqC0M891WjEnUfpFTfOU%2FhOsoXzKBkOlZYbl9myf6qF00jIHJxmqmmN0E84zf%2Fd5Q2bilXR%2B8vWYOuaimCN9XldZMBi9fYA12%2Fn51Ywp0jUtwca5t21%2Fu7Z4WWUJ11GNeTLKDET0aVVI0NctGae4H6qHqkHHNM7yS6narFGUtdpnu7WSAvORIu52jLLdzyYj47Pe8ugANZoTK4Lzd1NfDqjgoc9OKPXfC0YZR9sbRGzTOubgi0TOZ1Xw63ovB9kpmNeyuz6SESsPKtFWPaZZy0in2nNsv5rT0HHas2SvWCaRZwydUTRPU3QCbaiszvCOkyp%2FRBiMRxWtYPhULB6gOwz4DJlYVZbW4FMbAop2dV5lyryG1cQ6trc5NpKN77dy8rv7szj%2Bi54qbasLw99OU%2BwLO%2FobhGhc1%2FzSk3OfVkzK2P%2FJS8idOxEMSo3mL%2B8tlrax5UgnYQJITJkVVEsSb%2FjhAp600XsgSbyqgSn1nvb4ydNIe28Y6L0lfCWs2UTE2Zo3sIyS9VFnNkO6iyr22H1rU7CDi25HdijboiCXTOsvU5lZKmnYclKvlMyVAqRY8eMobWzeX0M3zEiXPNMPovyhaWpY9Tl05lympfLcKUv6gp%2BFTh9%2FVALD1no7PKv4UqnszJLxNdXu1jR2eltpqN3LtDx4nQcx%2B7mughC%2Bq%2F5uR1EP1oFxayldf41COl0VtybwOnkWwXprIcTVXfwVwKNa3ufBXv78H5cM9ra7CdjRRTsbCFAxjfPGRQR5MzWX3xGyvlYZtq%2B83VJzmzmRWeT3Mf6jOJGrs0sOjNn4TQXq%2FpzYCYpDTAVoIA%2BdBTHt3r1vLDw%2FzeEZynYBaGTeLcbvDvQMB9ZZTm81M22Rv%2B%2F9ty8XCA1SNZYZVS8%2FksZFaXbV081L%2FxwYmVPXzFpSomVXcO5B1olVhqR6GuVX%2FGi8fa%2Fk19hyJZH4XXGDEn2h10tMyQ617IKWT7vHX%2FeOm2Se3AM1%2FzlsRYj75LY8XWe6yctL%2BtYZk%2BWPhJ7maut4swX6YJeaT1jJpvJ%2B%2BetMRYBGctbGiEiRQ0L%2Bst6cPr%2FhJkzFhSC4UWnl4tF55rls2mfyItOJUCotOIsaNFFZ%2FauWWZaLFNRCQobIhOSaFlDM%2Bgg7ymJmuPQumfd7SoKn%2FaG3USyv%2FekG4oXvLm1nPuU6cvNfqIlS3MKZdGHdQRLgbZXC%2Fj5dV2Zo0DLeigGsmxhRjapvPggmComw1Cw7ca8riaUfu6xEh6Yf3pxk5z6uydWsyxVk7xMQeV5ZIgWzuGmnldf8LCKwObgLuLZVCMJvBZQeMKyl9WqUBd4sv0ykyR852bjb3zwa8q20HsxvLNyplsMJufBJGv3MO3ceLnfublS%2BX9x44YQ%2B1%2FatyHE5I0bNZx7KQ5l3rE5mcxNuFDsCp7zsp44iCf4kBE0FQ8iSSIa3HPONxTzJJjYp5ymudsXyLzT2mqcS%2FDp0BSzFGxxKSlbVmFkVtZ5QmxT5j0t5skVTSzVbWyx40t0XHiwuoij1I1wYNOUKEMrNMw5j8zNlbgc%2BcMsFN4XKWaZFaOlCVtK%2F6jMI2XmUKNBAJGFADjMOUQKfulwCwE2t%2BICXJxrrJygPHHlhPZ%2FPrXobSl6T4O5zJUTmfv8DQDWIvkmRUFNjYIi0WcIhsYIihNkktOanWXnuTDeVyusIENWrvAWiwQQ4xMi%2BBgTQC%2F9VdcEX8tSXfVZxCroW6n734%2F9JsGsYr9ilcW%2FBAirzLGwSuaigRaxn64SrKYAzf0U4Cyo9784BziLy%2F0PJoFGbhobpgIpDJPshrfZ18QCdOu1YRD1KkUkJiZFxMyIiC1TdsSIERWS7DMjkqL0Vn726SkxiT4eHlXsaYn2pBh7%2FCS7tvSFwMQk%2B4zkmMl2zdfDJ3Jy%2FyhNj5Me%2FnEpM2Im6X809olMiony7nXgftsihFBgSlLsRPxNmQb2qKiIiNYdO7aLaBvdJbpze79ke0RcG52RT3xEnL1MjR9f3%2FDd7vd%2FWlzww4Z1PtGxEZM1VDYlJkpzbgrzi7Wn2mM1Z6tqyQnJEbH9EvskzEjWMs8PrhSdkBQXAZW1pyoFxswIi41Ityd5%2BetwtZ89KYFsNpSdgpNlunV8piRjer8M9YuLSOunY9czu36qMClFb0ueA%2FHzcCi4rQTK94%2BPTtAJeGEp%2FWOS7XETsWrFXfYf1lVrAF%2Fo%2FyXGRiTb9V%2B0qyMD4bv4lDjNoxL5OSbO7t3rYtrRXQ6EaqRGTKQvpSXrJGskJiTb45NjImJjktP1v6d423acQPh%2FXh29bc6fyGNn%2FfEMPHrUS7LH6CIlTbJPZBapNDkmNor8gWpEJMVNxDnCiPgZdkxP%2F2%2Bqd6%2BidZGd9bdjtYwPy8ZrHom6POEdb9gQSsLG0TtX23JwjM8Me0Qsfkc7Pc4jGP8xcbI93p6k%2F390TJo9ivw01qPOZGyFuMSkmPjkibGpmncD%2BYuI5GRMNFVzzvKA%2F3m1JTIU99v%2BHciw6JuGVIbZG5YjIkMy0X3%2FB0ThTt62ZTvgMZU%2FeczSdZ2jVZ4n1Np5o08tqpYPJVn%2FubGUpBNpmfd3PeX0BLnPj3T6as6dnbzaac7HA73aaxknx3h10DK3%2B6dqmb83dpbXFhzpkaZlrRjo4dR0j3eW0do6y2Ey5bUVoUQTZ0XCdlfQzZ3A9npTynXtNb8SRZEPSkFmZ3lvW04iU4Q%2BUUX8JEUKW72%2FiSriR0k%2B3f94CVfkP5%2B3pXqcnoj1WD%2FDWVFz3vTUZaUdBn%2BD2HVB7DQtdxyVOoDa%2F8zMKsDjXiBlkV%2FVU5Laq4u3bbYNJPRu00Z%2FJtLqymx%2FxVUHFPZqW5PKXY4SbX5qlegAZ%2F53TzPBw0HwZCzoL4OdAVrG1bnOIL0DqkIHEE3wj79VwFqEEONX1pZXp2oEUVcOXBMILP9Moxz7ffUfyYucVb1t6UR0Z2X%2BqGux9ZqsRYCsxciN%2B6kW5SnNlnXW2LgWju%2BXvc%2B0iBBa3NSwFnuqYC2ym3G3qU8kr6otsRHJU6ng3tuHARenM5xyefZGqtQB3m1aW8gr6WMl%2BqT%2B%2FajovpRo62o%2FCMdx%2FH77CwvRlQ6ogjugCe0AvcnWeViNBkSN6tqSJNoB5akf1VyQRPTI6U9ZJr%2FVRNIDO%2F3sfO48l4ga1fmXVI0gWQ1HxAWqRgVKs93uayXSQHauYAP5eRjInUGNoViNky%2BCGpV0Na574oG8u6Y%2BkBc2Fxqt98btPu6D33ncC2v3FGg3RXNeDSfapemd51EtKiImLiG%2BV2JirF2HRD4wrWKV9z7aA%2BJlZY%2Bg4i2tlS9Z%2Be6jfpXsqQk0JAfy99oeWEHey6lO35tZVNMh3ru3do%2BztlbZwyMwMWFGDExiCG%2FzjJgWExuLV14Zt7YU6FP56XX6x9n1OGcQUAmfB4EGMMdXIwdU%2BBdHh%2BvWrTJjSsLMiVH6ND1D8%2FCD%2F8fqYh39p9pn2mOT0oXxi2su8gApHR9f%2BIP36Cw6pmbpAYU6UBTYMh1b8Z848P0a2PIbGuiWv%2FQctvye3rrlC2ZSy%2Bu%2FrUUwpKfjH98djL3IlzHNfocyfVSOM80rYUyrqF47EwZcGWBaCRPe1hIz7YbpbhmVpi2450kGoIjSxTXzGxMOhzcz6ye%2FXcHBODRlHCJFRCXjohRE315Z5%2FC5H8wMPfHMMIhzYBG15tI9lMPxplyHHx1Gw8kue3s2uOwEME6KzuFuHOZQgnQOedU4hyDGYckQyuFuZ87hOLdSDcVKhbVAhyGgg8bHNtWhuzS78aBUXDP3dcLgyCv9OINDZhVeINMnjKDnxKjLicfBIxhU8MAqVGIMPKrE4FNEocz39P%2BqyUjJUZK7V%2FdGe6w9TgdAwht3PVU2gYyZo7OoQBtWfyhNKaWpwosKz%2B3dQBvPoY17vLxYDEzn2njhEHrjzbTxXN44V6L83VjRt4Wnfp1EG8%2Bjjbs%2FLEQGykG8cQxtPF80FmIc68oNrjddTJp%2BgnjT3WKu%2BbOqiLSFP19%2Birb1oG17D38oyL48TI9btOn3L39Jm3rSpr3yawlxIYjXSIxIStYBnRIPgnU0HW9PnjgDBxAawGA3bBwsbCboDtU9XHMcLe4cCZ9R2sBoqbeGRn8NfK%2BOomy3fP25NBuneduymzL8Q5%2F0SeH9bfJMgKSZoGj6yA5IRaqj57cV9tFxKgcUfMr1g2ieqi1oTKcq5h4%2F9x0BxK71YPZ7JsGmSLcwgMlUXMzkpN9R6bxk6cJefAupgHPEvmYOK%2Bkmcuk0hiOd%2FVQcWbyq489ALfvdtpTawmtLVOtR8CuwMZ5dlzlcAbKdD95MRCqQbLD2JcuJ9EIniBlz9CGd4QzEQ%2Fr0U3hIr%2B%2BsD%2Bk%2FyuAhfbS2PqQXJTKUecVX%2F3O5t8DGaQIaC5BZGxlApq%2BMznRINtthhQ1au1KpsNuqYmTAmI3vW0McAMdFk0ClGVilE4lYpbyBuko3m9FpSf%2F6iCdWogXHmAMMGLNZw5VIwZiDQ39wKADfjM6wamkKUKsga2GPeYxUjNk69ieHpRaAlHeMwLH2VmuY8qrCdFEWd4wP96uqDGhmD1KB5tN%2FL0Mq0Bzc8225E3R7p4dxoZ8IIo%2F7qBFScWar2vWRa5xZWBtggh06IYUD%2Fcf%2BApVtixLLFR1n8vUKjX5FvTMLiRo5bGYaFh9aoowOM1rG%2BthkLSrKWsz8qBJSYWbbvduk6eLqhRfZ6OgMWswFVwrAWuzrg7VYPBJ3goeELf3w17nNsS6NGKr8Fkmo0lmT7OBgnW638iNhOr8BFSDustOhAEkdEAYIALnPSdrnsPE0s%2FCMiIaO%2B9kL5PZF%2Bzs9Q9tXpu2jLowW9LO%2ByUslgNNZV%2FNy1vfx98BnjzthiFmog803LjGcebkF%2FugIJ5OdDWHH1tkI8t4YXzobax7OpmwKcTaTImTvBdcQBZMrebcJMFldAZM7RgOuqwCIJRq8ZDa2b2UcfT5oo4eblR3FyvDmBPz1x9OlCF%2FUe6EPZfdwC2f3rs3I7kJXiAxlYEy1h2DXGNilYYAEEOzwGBzskkSQ2BOn%2F3ajgxSwi3rPDiLcDm8qZtxir9lMcCwaPCNFQsq1YQT7YdBqA9AK3KTRsLkpqBhFRroUUnWmrSnTTw9zpj%2BYVDxtl5ByOcx0LwKIhsfdbwOB6YsYnicYUabeZ%2BcphzsXuBHTeZ%2FVYRwmwZhoCGpNhT6bBkacq3P4uQnMGME6h7UdiFpY2RDA%2F%2FOk6NSbLh8dR17%2BjjOL4urUZj3WHXrME79%2FJwp6LBgG4BjcK4Mws9O6Ogt%2BDSTMdL7rnoLVH4kiIT7LyztbK7gyDrnDlXcHS8Dh1B8BSMWV3R%2F%2BUuICV576oxJScWX3h7cE5X2dZFj5R01khJW3xIDeGSmjyj8aICOqvCWEuJgmUOWZvXeQiip7POcQ4%2F7tICmu1m22BKmocmDDB0KE17rKqPIL9G%2Bo0tmWx4H2HDnuvHYaI8fndeR4PKdNJHwakGOTuiRzcXU0Jf1q83IlyhxLk2gic6ZH%2FBwFJ%2FjK2KzlxqeQihyHDPhDmKvwQTse2%2FkcWpkix0VTVORY3OVQJBC71o3SSvukG1Kko3laXTqnjUlHE7ZWuHZvTg5SkWNU7mGbe%2BRYhiHHjBBDBjLwr1ikZiA3z7UpU2MOnxpNZrSCJ15VjQnIp1Zckiamr68dVuf3eTAzViIrcoYQT6VAXqkOFr4xhYh5sQaI%2BGfWPKRAxJd9PEoMEDGfCS9DxABZegUiDnrrBaRCxBb14oVxM145ep1KfwkJcPXPZAlceeKF7DwIIMk4Sk7hveAaJh7N6YUUmBi9%2BAObChPPGWGWOZ9XXtZk6uMspMLENpWrCk3%2B%2FBkxRWACLYoERSA%2BfvS8EeC6RIjFHZsiFSFOWnLYofaBhK3G8D5wI%2FnElQOQASEuCBbDz%2FH9WxWp6Bfni0wkQYh7IBO5LYTb3DUq%2FPYhicwCFU77aI5kdElKFRam3ZFFV2BhVsUGSIWF7cMllJV5Mqem4vxFkNW66SXyv%2Bs74VlpCEyyQ7kWwQwP%2FljfGg%2FuCrq7lATYnBpsIP%2BnojBa1tfrjhO8RtvXuzyetF9clU1i%2FXrbjPhRJCC%2F3bSNtF%2FIBltBUbo0rH%2B9Gc7xoKbjQR%2FAg33xpnk0xoO78dNUAICl%2FQAAlvZwDwCLuw2rjAwAML3PcYcxo3RpkhiI98uCJSvD%2FP4iBoBlsSXfmIsBYCcOV3w5hzPIgPnS%2B7Ck9yytghqo5kOgCoKFCPTV67V1DvdbYQ4H%2B2MObYypw6L5Pw1FBpw3tmyOSQfKoYYARHsCYDeghc7hXiik3Tri5GQEC5AXa0OAnKf%2Ffnk%2BoNlIGeqFrslCRqh39h4yaTYOBlAFzPdBmEiKZjfV6V58HtN9f6Cu2ZLnTAnFbgMPIgPUS%2B%2FT22FEXxfrS7neGJC5PoRJnBR9XAn8%2FHmdw9KWxoRit2EktEjwLr3PSRtjUF7dxwIGN6djBgemgwqNRec8h02HRFA7EIG%2F%2FmgaTmR2mqKdD4MX5hrgno8M436NQEYYt1O4%2F%2BoaMor7dQIyoridNrUtQ3Hn9r6JVBTX4%2BVcie5ACcVtONEIqSiu0%2BNwJKDk%2BjoCxl0eH4JUGNezVw8RDj4bqMA4BzLBOEH31foyjPsG%2Ffdg3JrkCdrFuTqK%2B%2FJiaSR8RmlIQnHF7bedBNKLCoLYAvXXddJsnuoqhbXD1WS%2B84sTg5GK4%2Bq%2BIGHZ7Ff%2FYpP5uenYid5LBC8FF7laCyaSVnjJ0wvGwQg8mccYNnVTReKKusrO%2Bg8mA9drPSlT7x6bHcpc%2Fn5NhqNoIlMkN6ka5eRJpU6rKKQCviatuwujZ95fOcJia%2FQmYJITgViNNcG6Gj914sO5IFEsFzdOxNr4MICY2duQWrzboRNSAOJLb812qACxOusWVwBRUefrMLZDxwCi7dXPpTlSJBbPJUKvxEGveEnqPK2r808IrLVH6uosiJLU8dJ%2Fu9IP61SO4sbMAANuPLiPTCzZj3qzTbiTy9Uueltk5ebv4KBlvktfK%2FS9EohU4Nho4wVkBRxJwNoxHDppGvga7H5ta8N9DTIIBXZjAUFl4Ww0Juxq0sAT2OYcH84XP%2BOQCmLmO1j%2FvN2Igxg3qlRafgepyDH46ziHpMrxc2qCcaTwt6s1IVNQAasC6YnDOLgXTBe5l1tNoAvTBbLXYSWD9qm8h%2BqDCItfieQ9VFCi9NBbd4y6%2FEsP%2BZ8tQiqsDB4e4qaH1ieBWlOkaNDaoJZdSilBNrs1Q5sF4Sra3NXv4VSi0Q9JlPvmTzpLGuFQNp%2FHt7f%2FYQPJjULl3rMjFWw2ChuELAdSgjSQPI0u1xviwmCs0GTucs0p4sxYIu9rS4hTR4Rk3zUrx58jwvnIJeIs9s5aQ9uzAD89boIY987LZ%2FMVhNp%2F7XDSfmEjZrGvawk3dNz7cB1HnGUJ4tRx5hT8cQhvd8NO9zBAnOceA%2BK80FxFnJRR4N8ZwAhvJDLsvKUK4rm4OtGsUgoXXOH9rgpt2rZu3aad7szNPYxpy88akUnH8fHFcZTa5FkDHYxaEyUFRjJ7N%2BPIYld0ybPgYxNxl8QbUWtRXqXplMOjWMph%2FMp4zoFtR59LhoHWDLo%2BFfjE4mmgJzBrBBzG4%2BgZzfJeCx6k6SvvuTJ%2B%2FSyQ5G0chzcz4DM5LcRmylNCynDHC8AlARjUBW3aY236iBEz1bj1XfRZ1VTK4fgSziHZZsSR51JBj%2BngwlCFcbUBcOiAEXBzcOGhmEOSKSmZV%2F4e5XB3HbPXip94%2FzZQdCisBzrEAwfYxtrWFuswQOiQaECqRXkVSOx3HHnlbc7gZ65CM6bCTFAhRQT%2BE9VIF%2BFuAZB%2FeBzuEDvf%2BgY0WicuYkayPWnilIhpMXjD29sMTzec0JAKTzs9nlAixtaGKhI%2B3XDCH6n4tNPjidJAXP%2BiBFA3nKiKVICqN5Yo%2F5kqIdTL45sjFaHqqFOi%2FDBFINQDn9LdeY5Qu%2B4eK9p%2BM0rZvqbI13r7%2Blsl0fgVcoNQ8z2NCNWDItQDhzbgROMgHaIeXnUkEj6jtBAZot5tSrYIBER9afskQwxfls9iOMWoprpDJWFw7qe%2BSIWoPdZuFOI67h77zWW5UqmnoVQslVeKiezj%2FjlA%2F1p3ln08%2BiZS5lFcXYAAgi5ATODMz2WBleyjs3oeUsHo2P7bRVS23FX35vvWswzgstP7wUDtejATL2WqpXipXDxsZPpI5fOW5ev8NEseMXQ59Ogd9CTypQnxGFD866urSE0wDplmU8EVTTBioChyjdscLiftDmeHIhUnNmv6WLiyvP0Ja%2FPCmqJC8EQqbJLMwHvQrQT0uNvVfXJx5qgaSEkuvvhagxLFyFuHcCzFkoumFJ3itgmfsSUJTy4eyBGD13HxjeMq2h0mpeiqw2r7KWn%2F1nuKdsnuNs84%2Fx4prBR5xrE%2BXRz%2FlqwzZUiVTPXQCbFIBYQtZh6xWXXFxToc52Y4Wkppkia4VDBcJBZKIVvalKHAZWGGnOOS0SORmnMcH1pG9iglXfrGnifpi3H7VyEVBraq7Sk83rl%2FyQyrkl%2BYQ%2FcEQabsBdEXr81%2Bov3n4h7bSHYmK6ciS87sShRxwPHPyxNUNLeGoO%2BsxSwub%2F7qkdSe5BsFWvz96lZov%2BBPO22%2F6lCQzaK9jv7K6egvkO4%2FQ50jzTeeHYY%2FNuDDIlfwx1X8UQqI8EpHQIRXQtznIAtz8snE6vj4wu9Ujg4%2B7R3G%2FB3NcqUKNLeXlP7NwdihH%2BQg57H8AfWVPX5SoC5cdDWKMnrEZoL2JacQY1RPgY3vxcNwIkGhBl9x%2FdQVYFAYg0G%2BpHRy%2B2TYT8ECTpWx3bKClohiu2rMG38Um7WVKctTc2FXubXITRLktSkd6waFkx800llm9aUssbJ4E%2BSL%2FjLOW1YQQrkdb8K5pTmsua2fLnyUWBLSeZe6AEiCMs1JHLU%2Bgp2YrWCHRb30ZncqSOGvcFEpA5h3O3HLfmNjjOurRakwOG61ERB2HaSRofLx9S54m7iKiLz35kohavcKuvd95JXn2MZcm3Ymc17owhWk9SAHoLRoOzbnpR6wHT1ESSZbbkHHIzdb0BmLo%2BXc5W80dS%2FlLk9LAWLdYAkcHvi0FKngsOtuu0R5RzkJHB749DpSwWHX3dE2ifI0qR8OfHoWqeCw6%2B4o0fi33lJp42%2F7kLG08bRo%2Bmackr28h4zZy4ei7R4PGRt%2Bjdxgw5W9XGYvX22EsWFQuPbWdRSJP6K0%2BhIy3HH%2F0MtA%2BUoCIXzhMa%2Bdp7nLxHyOXl60waOOuGLqs6g%2BTsYwlX8hlsrYPZnK2T%2F9tpBz8VynJwYu1DtET%2B%2B4u%2FQhvPgtraG88M8nj9SZfqyNi9EfMTGe4XCqbzv5GNHEpIj4qIlJ9ugk%2Bwwsm3ebdt62NohTIE8Ym%2FWmFDoor8NhH%2Bn9f%2BMv26BLLs3W7I6hNgjzzxbzBTKaoCIzQR5Z3Pzck5vgH4digs2xjG%2FyDiY%2FfdItECoL0WBUVSrENOZbx1lJkEkIZzdfsgQgnYon8FlnGAOmotNGhHi1MhOCOoZwESlo6tqQpPjdJkybY%2F6qNiuINhg4RL1GHqvzRwwXZHS8UwujuG33FKqQx0Av4VnAm0q4LIATDndwwvRRiq877v1xA2j%2B6c9k%2FLu6TUVmEZSAjscmOZhxVoQzGWOAp0QeNwznDakksnvsePx%2BOFWEpUDQxgKhCBTIQod4t2%2FrbWuPmNSpfMCug%2FedjpmWIxarPUwIQ4esLkzeHSZ1gmzYMrFLqTxTmWHXb7CphgVx2nTwthF9wLRd6GNvb1sH2UXwb2GC%2F2hujKXHeAeUZx1wO4Xokj2R9cAjBsVoir4n4j0YSqnqjmpzcC%2BpJRv33q%2B%2BVJk4TlAq4cgtKies28bb1gxxOWlwSONPRJt%2FlcCiwHFOCJmIBAAcM32%2BsOjyk711%2FOfvgc%2FW%2BAAKLKOjQP2hoVb6c28d3JX%2B3Hm4NsM1tNvpebQNotCugPWZZwfE5mtWHnF1lDEBt%2BOZ47Pomw83UQNd78mqZsSbF0zbwTu8bx1AdDu4kL75%2FfD27ngGcGnfpG9%2BeohL29VhfPNcrDH9tWPtyuP0zTvnKM8H%2B98x8bw00ZDW0tWchugG7DWu5mwTS7aQZkDFLxIfG9XNLrJU%2BKMi%2FgjAH0H6Ryp%2BKO%2FD%2Bl1NyHjAcV783YAy9ehR3ry3vn%2Fj3e%2BXbhyioTAdPvnquL31SC3ztXeOvqCdChrtNYaczx0Hx5PxZN0vHO6TiYRPda%2Bx6F5fB2h2dRg1ZXy0PGDwhMAH3NZE5tLpiA2XampSZNfQTxBSJ%2Bwt1xm0tZqsfLkcpIDuWhcuR5JNGbiUp5DD%2Bay3bQoft8gkCK0N57PmluubXQnChubMfM5jNOcxtT6PMwwaHv%2BmBIhff5qBspGTkDIZfXia2So3G56827T3tmUH8DDT2rBD%2B8e3LyE1W9OwT3cxyOVDBlBGvak%2FVHGOg7W2HcPmpWVwvQwkT8%2B0kCok4Ft3BwwKj39JCvPuBXB1WpQYluLC%2Bq4yCsrWZuiNh0hN7oS06ybML20xkcqlLWmwqJokyn%2FW%2BqZqCxwvQgVsEF4FtOIVcWmwNOjgdj%2BwqPh5co6Z53om5Rcgg1KJXJXUAIN%2BFtWQhWED30FqrqfFsmdLLJWCNMnmlpCU6iOUKuyNa6MnSQkfT1j9pEq6VOW6sPXUR6sJ9hEpH3toZZsKLCzrs2a%2B5lKX4%2BemIjXl031EM2Sly6k5Ypf2n2isy6lneFekw8I7xqK%2BjCOZdKNpQbIzfFCx5ctXRcazCdMaTnMoo4oR0KmmfMODkeKFSoox9OYgpCaEQtqFlVgNKnmxfWcCDKrx5BAy7rCJ2OG2euHy8jgpmyDtSE%2FRA43NRYLo6CqyyS4SPnmZf0lus2pftpzwKbp%2FnRxQzFpYkwXDvKNi7Nw4GyI337lyzizavBJtXnnNJZsU6eD6Dh0WeOqwwM%2BD7AouuHZ2OE4T9dI%2FDm%2FCf64l2aCGJBtUHc8qbrJBjSPIwWsdMqygXJt2uVBiXOJfrA2DOwWcPBmb9Yw3nG%2Bthpf4kKR5syKOVV6mvb0ZWjzl8HAz5TD6GMvmSacQSDQcABwqQk07nAvYjg%2BC%2FlEOip4G4WRFNZGseDAMOni0HNLr%2Fvg9onikiNWWjP4amRSqBQpVwWRu1MdkSjry41B3faDWNU1ViOGWxEUXKYdPP6Yc%2FD%2F%2FhHOoqwy39f5wsrU65vBhB8jn9MOFaBAPt%2FTFHCbzQZgKya7ucqqncfgRyuzOed4%2FJ2xGdS6RAw4BYmyfgbM3G6rjdG4kUycr61lebVdXBKbCuj89iygu%2Bg83mjhGwVS68Az00SAxuA7EQdVgfVyY1gai%2BTDp3AH%2BjRyRd4ZQn3O2xJvSpz085ORP4b4XyMm4rKPpLJEydroYWQtzG0vJn78b02HIkz99N4SKYYVvDuXe8HfjGkjN%2FfTd0Fe0zWktzZ5%2FNzYeP%2Bi74Vmktg3ibZnA80Vbm9I2lTele5M889N3Qx8pauQhaVvwr1UsTcRSP31tu4UMmecHiNzP343peSme%2B%2Bm7wSZk2N%2Fe1b7gR99%2Fwo6unsz8IhI%2Bo7RuCpwMvQS0rw7nMC5SDeHbyapNB5YzEYvg9PQiXv8aUdzR28gIJ2c6ngROVkcGODnZMJUM4vMHYhIJWGtCk0fvIyOanFniWg62q9fL5gXvidOos7pnSoKkyZey5B5jEyXdMLWq5Pt%2B8T6k4sR6Y2rb3ODEQeJQQekk2OMYhBFhdzzqttfVx%2FaG%2FmLU7cRH8R7Huz2OOuQUOd4uasbm3GA1ItS47xzgE%2F38MD5lz0eyVv4qXDyEjHCxtSUaoZcXQHL6vp%2B0F5iKD0zVhxsTumC42Fjk4N8dbAEVWXZHlnUHl3VeAMcndOwWf1njeaQWmC0%2FmVRiqbcov8LYktGy2HgLGzAOGRFlqxIrvUmkJruHZDfgIFTJrPXBMHmEqO1uIZ1Y8HAHK3WFyAaxKC1bfnK67d8UMlXMKbBy%2BJtvIMNO4udDbFYKyScW7gWLmXRRHzzPjQZogA9Hrxe70y53E3f5PSDBUtSUrVn3GVLGmVl%2BoZ%2FV6dzQm02QETv2Q1YDzXyAge5jJOualFaHrpmDNYnhp77LPxFyLLrdjyTTpaOtV74Q7uG8VDSOpH5ocPhqGKmDy1rIZK6bMkDI7Fy42aEgzb3ZBaR9DmsflfuK1D7r2ADlKEMFQI8D%2BK7i2v%2FBqdadiUvqIgOE9L%2FCorR0BjNC4KEb9YTjv4HLW282Z1ekLPi1shFC7kzMyUUGCOl%2F5WlkLKgi%2B1AAIZ13JgKEhG299R1x%2F0Fh%2FvYmGPunCAh520cK8zsTl5ItWgk8%2Bl9hl1UIVYjLF8L2XHZzcPwmsJ7qqTP6Bs4YfNAB3%2Fhhqg3TwWMxMoHHEm4sXumWKDZFb8OW2v5Gouz5Gcxhc7xurLvz%2BQnPgjCoo4ELSK4mSQFP76AOyIAh%2Fa%2FEmrQikQlOTWU4UwRg3T4TxnASnD3B88yzhrSazuAEMsBH%2Fysie1jbCuIHCvi41FP0TzNdqd%2F7yum3ddUVqLjhCsnNC6jYGU13uIKKwVeRESp2RC6gYjC9JUSCih0dalsOFYPptpsEFTuWqG05VAz%2BDzJCxU4iki72F1DxZLObyLBJ%2BMFBh4r%2BJKiYhoxQ8d0SF1Ax%2BAAyQsU2QobHM11tEx55MwBDxaE6VDy38qVI%2BIzSomSoGIw3lJB0y8mgpKnqbEpvNMHZcdOFJxYFWYWlB28htYKs58PfHVYRm95c1wGGCaQwTo6FyRQfT3%2BcBBG7Cr7wKlhkajbh%2FfQHCbhZfrLbc64%2BV8gcKC7lSwrZIakmndVQiuOWihtcjNnBK9urILXWrM5vpe5U6wi3CvWHwVIRRmOguJSvJS5wbSfw0Yk%2Bbu%2FmK%2Fy1ejZwv87Kj0NfHONQ9aGndHUtHDamGT3Na9FVu4Z%2BugypKHbL9cslridXci6LTK6kYDu3myjzGIRLRcNFV%2B1raYSsJ8nFQxJkvX5D7hEdpc21xAeRrrpEh6w%2FIiNk7eywhKzkCpUIiLMDoZAD7qrKwSmK3xuCt9XFXfIUD8or2rhNbhZ%2FWeUcMmLRMg5VIemyQcv74owKhQ0choxYtJsldCMKQXYzw5kKGDwNspu9%2BF0MJxvirEGoWFmsSQc9Z7lHpFVIikRGpOWQqlbqGa6MKbNI1fJTEWlHZESkXS3VIjlAevTQTorY%2BDV4n%2FvwqLCip5g8fSV9qot%2BKs8VeoBUXLr8ZEWbuiAWnZNewgOe2k9BKjBthozAtL%2FNMhYMg3NAU0w3jCXwG8bwNWw8FuB87pOlNL9oMZdMDPwSvuU7mgsZTGdsy185SNuzM7lrSlIdLtsXfbOWXv7Fgem0mfskHZd%2Bd4IDU28GTLfswHeuvIrR6QT8cQJD1Pfggj8AplfPADCF6%2Fzc5DZ3DRtLgpMOTP%2Bk3F%2FvZZEKbAzuEgzDejQMa7IPgyeR32uDdUPxec52vD7rz8FQLjYFF%2BoHSVPGrgFPN6AsH7EAv%2FnO6BIjy%2FNQCLsR4N0dqHnbOxlT3Iwv8Pi9JVwZp2EPHScWgR%2Fi60OWdJPi%2Ba4hz9xBtNyNdceW1TVtpuSgNyjYCA%2Fz3GbALQbGQw3M7WkYD42x%2BzTh65q55F4UKLCDFToeJMuTpFi8a%2Bg1Xv3Gds%2B2%2FDKbW5ddynp%2BLKgKB3XuQNzfCxejbA7HidZEUNUHY%2BU6fJerNAg2i7x1OSrAJNhCCpk63xaU790uFnyZ0uSemcL6oldLfcWVnk2hV3Hx24M2PCNancQ3%2FfdfIT37pheEx7YisO0a1P1tRCvi2AWfW0L3cos3Vfp3Z1cYsHBv4slI3r9343n%2F5lUTk90bcAXnHWQJe4u%2FuMaOQ8xmA%2FXYMTHRLlzfUIK9pbXY%2FXwM9va8IdXPwhHcirxtNFJhr962RG0bwNtORirs7XnDy0A3iLedilTYq7cVkWKpnwx7f0JG2FtS4gL2lta6iFTY2%2FNGJSFD5gW7gL2ltR4gFfb2vFFZRB%2FnB9057qX9O63KInjj46%2Bn0zfe9NccrHv9KkXHTJ6SDDdYIxUo71x1m54G%2FiozKBI%2BDTv0txMJ9BNHLeK%2BYseO1Cue8byxhOMw6aiFEU3eyvJAKlCuv0u6N8V8XE4%2BDVyHnzv9CUo038fn%2FQvC%2BZS48Gl3Z4KLgqssBN7XbBz2s0M0tODAdMuKdOOz1TmM%2FFGjkYqNJ5TxdVhqE0fOxWJt%2Fp4Fq%2BPGXJvLAMS2RuNUwkyx0P%2B1OSkl4dmn8iL7xLK8DSaT5f%2F1xlSAlE1lkKITvf4QkPIUph69HdEKH4868jtS8fEby5ojS52miwONN%2BFWgT2zYI7HeP%2FKUHHQOUZayjwH10jxLKgu4Iw7XED6qAu4iQoo1S7fG9QfqUg6frKPw2Xyl%2FigdHbYGknvREYkLV0AaT6O6i9qBU7ZWBKUnt48PADvjU2Ui8vJ9RH6139HukfVPldItalA1UkhxitczCqpaUSTcjdXIxVVh7STzqOZlwmRxrO2Sydh5aCu4xT2zvtDBKouaOEWT9f5siFS8XRK3d%2Bk0QYrgkTeXWlcIQpKrRQ6fnYeMhYOSBsQskLhHE9nOEKgt3rBMUJ8lcflYHKxC1aor1Bo6Si3gFqPhqRURQDquK%2BekaKheniY9kuqe%2Fe7SWv8JDxtK%2Fm3aHi7MsSPpjDWgnDaAHZhX2%2BK48cs4X4fwwHWUz5PhKt3Pf3oGJl5FrNZ6tWMjVIsW1sSquDk%2BWHEu7IWsrMnY25fdbjE1cUVLpECSXFSeYbfHzaL9rSKkJQLYCB9%2BiOCsOFgMS8XoMeJz3dVITXlpq0lhxUdJblbKbvpo9jhdbw93BGz7axlfhrsYQDhRXnlSE5LOjw8fsVu%2Fm5DBsLrSTf0xYuzCjn43yD4rT90Cb4u5v4A8%2BFh3wTKQRweXiEu1ekhDg%2FjTocj8P%2F4wGIXbrfahDncgRv6DuANpyUDhBdn15emh6K8sp8jCrfncEbbHMIMiipp5HwyIF5PcfMGORQ7GqsyQjBaESgH57zyNSkjfoB4%2FAp2kb9gJGt0Gy7POQElE5swxL3TWGgUZj5A7EdvopEPEJ83qUJOkGxuJ1QhsAEGymWw2eEXpFA2RbvtDasMCHhbu%2BCrfoZ5SMeKfUiNsnKs%2BCOuGLuEjh4rJorVAsXgEoZNeAF%2FB%2Bb3AzasGFw7vnEqR8zPsJPENCRsCDiM1GRxp0vS0c6Fa1IV1LwQGVFzWTGm1HsNS2tlIyNsLisoO9dPUHBzDjLi5rIiMjnXjVOAcy4yAmeWO4HG82XkTJPhLhLGF7oryPkCcoOcs36JlJHzfeQGOWduj3dVXHAg%2BzI7dHzmeG4kfEZpveRDx98%2Fn45UJLxijnz1tNW9OGnetrzOMsySQ3%2FxlKBEpAJhp%2BdWh%2BvQv1EDj54qQn9uVwyEO4JHD5MvYMFLRjuGnKbKBHIlklSZEKvqYCp0VQpunzdmUo%2BRa09c1Lme%2Fr2Vi9qEouKRJIfDr7OZlL8QKZJkv8YkoUg8ze19h8fPsX8Qx48jg6aW1qQ3Ac%2BTSlghI7p4FM60wTr3lCfecbOLifRqAAZ2A9yVJuzye0AmHIFO16y7LOkEqC3cgA7Ml6X4quj0FDKiU1anbtiiR%2BKylBsNDej0%2BlSGd7KyBj3BdTZ%2BDwh0E1h0zbqLEnRzWbngRpWwgTOQMcNrc1hCN8i6b24l6sJOpEMHjcZ5FrjS8YNO7GgefcMdEtXVIf%2Bsg0Cia9Z96XiC4gk36hw%2Fux0ZkWh9m5U6pGqP9Ay52JGoU9ANF0%2BE8XXD%2Fed4MumLUVD8Fo21asjg6NJGproDUmck1x2ctuylNDedZEjvGi9ODGn3nO1fRlGG019c5wulj48TsPwfRuI7fKuKpd970fTfcTGhUUM9jLW8FjUKxQNJtlRcZjNp2QXhVM73zj9SIGhzfLgI2rNq89S9JWI8OS99%2FJvS%2FhyiNQqLWVTJD%2B8hOe0%2Fn6xULr8J9CDlCfSfebn8HAav2zBkLfi3489uksJFoePMd3AfPWAzgbiG%2FA4%2Bel3%2Bh%2B1xnyzD%2F7ZK6SzcJ2%2BNwEuEGiLFcANSER%2B2laeJ0FGXKDtxB%2FfRRGSEv%2FQumATpLpi6HPH8BCeS3x8iXXOGv30azghDxc3HNnlCCB1H%2Fi0P%2BSbuo%2B86TCqSWwt9BcS71wjKd%2FA%2FcnBxPMSGdjjM9eaxQbmQsfuv9SgbfiFj2Ic%2B3JL1FJS6sRyAuZow47aAGbcPuboHgzkcgpaMEJa8DaVgG%2BfJkDV0HLvzRlzEffRjU8ddmswv4s5wtIJKWB%2BohK2FQwSUIx0K0dllj%2BeW%2FD1FgqihQ22I1jLwK7gPv8%2BNx67WOZciaQXVvSdI%2BhiD%2FDtwFdHWWKzVYIEjlkN110d2ywxv0QvjSdm8wKojj%2FiXiPG0ubtS2LAOGQsbpH2bI82VwgZaKCAVNkiXz0JbUdiwHhkLG5o71LZBvG06MhY2NFZlEDiVnqq2xqnOD6RYXPiDxw6k4tRea8dKhrhfReDUHzyo0cT557XjhAyfDXRV2LB%2Fy1kdpt5MDNdeu5QUiT9YuvbJjneJwLnj%2FqF8IkP2QCLDhcdVlNpWqNvnh%2FrK8UN9P%2FjiQ30%2FIHf1Vdr%2Bdfc%2Bk0%2F0XbjYJ5o7PT%2BwNgEGcbBxbVxYT%2BtOw8%2BjMtRATcZElhjf%2F7yJONfnI9xhR7sR%2BXTMHV9M2f%2Bc19r0%2BqkUdYGp7Xs7ryqM1LP0rdPfvmR660qc8Xhep7frsbHHjuf9%2FN1G04u3qhjqg%2Fr9j47mefw%2FGVYU7w%3D%3D";
      
      private var localTestBattleStrNow:String = null;
      
      private var localTestAssets:String = "E:/workSpace/assets/";
      
      public function Battle()
      {
         var _loc1_:UISprite = null;
         var _loc2_:UISprite = null;
         super();
         AppFacade.instance.sendNotification(NoticeConst.BattleBegin);
         SourceManager.record = true;
         this._gridLayer = new Sprite();
         this.addChild(this._gridLayer);
         SourceManager.mode = SourceManager.MODE_ONLINE;
         XmlManager.isRelease = true;
         SourceManager.mode = SourceManager.MODE_RECORD;
         if(SourceManager.instance.debug)
         {
            UISprite.stg = this;
            BabelTimeSocket.getInstance().amfType = 3;
            BabelTimeSocket.getInstance().useEncrypt = true;
            Config.mainAssetsPath = "../";
            DataLoader.BASEURL = Config.mainAssetsPath;
            PopUpCenter.init(this);
            this.show(null);
         }
         else if(SourceManager.mode == SourceManager.MODE_RECORD)
         {
            UISprite.stg = this;
            Config.noToken = true;
            Config.noTrace = true;
            Config.clientDebug = false;
            Config.serverDebug = false;
            Config.battelDebug = false;
            LoggerManager.isRun = false;
            XmlManager.isRelease = true;
            LoggerManager.isRun = false;
            CustomToolTipManager.instance.mainContainer = this;
            Config.mainAssetsPath = "../";
            DataLoader.BASEURL = Config.mainAssetsPath;
            _loc1_ = new UISprite();
            this.parent.addChild(_loc1_);
            PopUpCenter.init(_loc1_);
            _loc2_ = new UISprite();
            this.parent.addChild(_loc2_);
            PopUpCenter.init(_loc2_);
            Core.popContainer = _loc1_;
            IconInfoMC.setBase(_loc2_);
            if(this.stage)
            {
               this.ini();
            }
            else
            {
               this.addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
            }
         }
      }
      
      private function build() : void
      {
         SourceManager.instance.debug = false;
      }
      
      private function resizeStage(param1:Event) : void
      {
         Core.stgW = Core.stg.stageWidth;
         Core.stgH = Core.stg.stageHeight;
         AppFacade.instance.sendNotification(NoticeConst.STAGE_RESIZE);
      }
      
      override public function get isLive() : Boolean
      {
         return false;
      }
      
      public function show(param1:Object) : void
      {
         if(!(param1 is BattleModuleParams))
         {
            BattleConfiger.getInstance().battlePara = new BattleModuleParams();
            BattleConfiger.getInstance().battlePara.battleString = param1 as String;
            if(param1 == null)
            {
               SourceManager.onLineDebug = true;
            }
         }
         else
         {
            BattleConfiger.getInstance().battlePara = param1 as BattleModuleParams;
         }
         this._hasIni = true;
         if(this.stage)
         {
            this.ini();
         }
         else
         {
            this.addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         }
      }
      
      private function onAddToStage(param1:*) : void
      {
         this.removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         this.ini();
      }
      
      private function ini() : void
      {
         var _loc2_:Object = null;
         var _loc3_:URLVariables = null;
         var _loc4_:String = null;
         var _loc5_:BattleDataProxy = null;
         stage.frameRate = 30;
         BattleConfiger.assetPath = "../";
         if(SourceManager.mode == SourceManager.MODE_RECORD)
         {
            Core.stg = stage;
            Core.loadingView = this._gridLayer;
            SourceManager.mode = SourceManager.MODE_DEBUG;
            SourceManager.instance.debug = true;
            SourceManager.record = true;
            _loc2_ = loaderInfo.parameters;
            if(this.localTest)
            {
               if(this.localTestBattleStr != null)
               {
                  _loc3_ = new URLVariables();
                  _loc3_.decode("battle=" + this.localTestBattleStr);
               }
               _loc4_ = this.localTestBattleStrNow != null ? this.localTestBattleStrNow : _loc3_.battle;
               _loc2_["assetPath"] = this.localTestAssets;
               _loc2_["battleString"] = _loc4_;
            }
            if(!(_loc2_ != null && _loc2_.hasOwnProperty("battleString")))
            {
               throw new Error("something error..");
            }
            BattleConfiger.getInstance().battlePara = new BattleModuleParams();
            BattleConfiger.getInstance().battlePara.battleString = _loc2_["battleString"] as String;
            BattleConfiger.assetPath = _loc2_["assetPath"] as String;
            Config.mainAssetsPath = _loc2_["assetPath"] as String;
            DataLoader.BASEURL = BattleConfiger.assetPath;
         }
         var _loc1_:BattleGrid = new BattleGrid();
         _loc1_.createArea(8,3,230,360);
         this.stage.stageWidth = 1260;
         this.stage.stageHeight = 660;
         if(SourceManager.instance.debug)
         {
            Core.mainView = this;
            Core.stg = this.stage;
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.align = StageAlign.TOP_LEFT;
            stage.addEventListener(Event.RESIZE,this.resizeStage);
         }
         if(!CustomToolTipManager.instance.mainContainer && Core.mainView != null)
         {
            CustomToolTipManager.instance.mainContainer = Core.mainView;
         }
         SourceManager.instance.grid = _loc1_;
         SourceManager.instance.mainContainer = this;
         if(BattleConfiger.getInstance().battlePara.battleString != null)
         {
            AppFacade.instance.registerProxy(new BattleDataProxy());
            _loc5_ = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
            _loc5_.socketData = BattleConfiger.getInstance().battlePara.battleString;
            SourceManager.onLineDebug = false;
         }
         else
         {
            SourceManager.onLineDebug = true;
         }
         AppFacade.instance.registerMediator(new BattleSkinMediator());
         AppFacade.instance.registerMediator(new BattleMediator(this));
         AppFacade.instance.registerCommand(BattleNotificationsNames.BATTLE_START_PRELOAD,BattlePreloadCommand);
         AppFacade.instance.registerCommand(BattleNotificationsNames.BATTLE_FAKE_DATA,BattleFakeBattleData);
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_START_PRELOAD,BattleConfiger.getInstance().battlePara.battleString);
      }
      
      public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(BattleMediator.NAME);
         AppFacade.instance.removeCommand(BattleNotificationsNames.BATTLE_START_PRELOAD);
         AppFacade.instance.removeMediator(BattleSkinMediator.NAME);
         super.dispose();
      }
      
      public function init() : void
      {
      }
      
      protected function onExit(param1:MouseEvent) : void
      {
         this.dispose();
      }
   }
}

