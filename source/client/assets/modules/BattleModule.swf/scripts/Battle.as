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
   
   public class Battle extends UISprite implements IModulePart, IModule
   {
      
      private var _gridLayer:Sprite;
      
      private var _label:Label;
      
      private var _hasIni:Boolean;
      
      private var localTest:Boolean = false;
      
      private var localTestBattleStr:String = "eJzVWgt4FFWWrk5uA0l4xQQBZTXwCfh9jk4CAcUVLDQgLyEkIQRoSDrpatKhk247zVPF6k5IwiPg8grPEN4gGIWB%2BBij7YjKIyCugiA6ZhQEEVwZdMFxHPfeqrq3zq2uBMLs5%2B74fbTVXbfOf8655z%2BPW4mOsbTLtfv9bilqiCU6xhLls0%2BVUNdY%2FJM9b5rkQ8G9IW%2BsQ3JKRQ7ybU99bTt7nt%2FlKUJnjtwT4%2FNML3IgS2e7z5cmqb9HRRI5rZSlsT7tR2SJw0tS7IVYelQMWdDJoXzJmO2V8PPql0y7e7qEysaQ%2B7chFI8E9crKrlqxq9bkyhKLpT6e73I7VFSkqKtit8EK9oxGlrZRUeRWu9zpTqfkU9fFql%2BGO1CwT5SfqNAtymH321FXovjet2raIwtZ10Vdfgde1g11u0u7%2FdILzd3%2BQ237Zp%2FefYzcVhZEoK5Y4z2XP1altkH1W%2BMVjSO1uwyto%2Bq025AlHgVqIm7aQTFObJU70kKd81YNdU79liwFKqZpTUPeZg35LbykO6m%2BVlWpDQqs6x7mJEVV6KQljpv2UUIkwMFqt1K2BHtos1%2FHUX807sTz3ltD2XPpftVIsuWCjqL7wq%2F44tdff%2F1IdweEnifdPEl0XOx1at0HdV6jF8MN3ORsGQox7WwG3agbh5iK2PTt%2Btpmb1%2B6v9nbZzOavX1%2BAB9i2MmqUBxiF5PCnKOAQecs6nsrW4Bh2dZvcYcFcthGl7VvSYjdzvIgh1Oo58H%2Fs32AnoY5%2Bp5oFNEWFg2jA1pQDm5vsgxENGf%2Bb5jwMaPXGXP%2BXboHmISSCJoA1ukqQLeUnJzZYm4a03%2FEv2z6j7hB%2Bq985Fa4aUz%2BEc0l%2Fx9anIHp3sPkH82hGOgfGY%2FOFd1K9HMQMTeI%2Fn%2BS%2FDeXZZkHSoxlaI4eh8DPkaphEfGodP9zytOxUtFjtIVDFUPCcwVe%2B%2BXNV31y2UMXxWd3LOqHrBaJYp6AMgLBPreqj%2BI2TlbdQy0pBE1U4%2BYD4TcrtzgOqviKW77snb2KelbmiHnPhu8xZkTpa%2Fe0xBHa3vD7i8WUvJlzK%2FxltlUM6YaiSIK%2BIoSV2xkmji59VFkfKMlpwtWGBeHOpgtwUJm72yDB4PACY1V8IBpFGguAJmJ9QhMVQLsvNFEBqAZ%2F69VEDYDPm9QA7fYVe1gR0AwAdaB%2Bv1MxwEpzJ18EMGWCZ3u0lMOqTVBIyb4OLc7AXVSl%2BCBRfpj3rPZDQ57FaM5UxZxIFv9BECh8BeHqeK7ymIHV%2FRTi3dtUHYe3TQo1uG1WqOHT6h6BvguqlqdbpD%2BdozwthBvXtUluGaalcJlsWjplPi2V39XS3Kn4ulLvCc5mkJ5gLhdxNDdFMpzgd48Yq4F%2Bs3TVwOYGgcgbDAKl7luIw5tIVoVmDg1P%2B%2BFTJEnbyhQJNGcS5j1Nt%2BS8Sf7F5pwY19L0azajRd5oRut0SyhqmiQoynyCQB8YBlE%2BoyWxFTahqCA9FZD%2FVxOKoUtFzXWpFyP%2F92LT0LqiZmMTdJd68iEuVbod9K8z3xiSAbpRMmjBwYzm8FiHBPvnm80Nzfs%2FLDdo6fL8AG2EgtThe1pyfnbh7lvOy1wSmqMAsbyscVSfIeatSbcYtNBvlu33YAvi7F6vz%2B4qtrtbtU5PT2%2Fnk2bafQ68ppM0yyv5XFJRnoTKfbFen1Tsd02VULQlKnfqcAe6uxuydCicXuzKw196ReX6XA4kf7K1IXa6z51NvrXq3qdfXmK%2Fvv0fsic7kvsMcAyI8Uv2wiQsO6rIXii1uvP86vpvdleee%2FH5B4qTk6OcbvtUJLSejuUEV42KcUszJDeSOvs9frt7mPdxT7EfLVgyM87p8RXalbP1Y3Ed7D7fMMnnUX3bOp88iuM7Kt%2BPrwLf9o8ptM8a5kVlVePb5U3HS5XLWHKZRo77hTjpqeku7%2FAipwc%2FHkk06%2BDyS4XZ5OnFpdu6K1%2FwP6%2Fb7peUX9dbY5Ufi6YXIkucet9VKFkHf5zSOFgQhK4z7NnaU7P8WF5Xr8cvFflddrfLP5uAPGgVswTlP2tSslWcJCvXkQ9ZRSlBubTc7ZNcWCNfnpSt%2BsDa1e4rzMYbkW8vKpawkCz8byIKLl09xYaCr06dgiw5WIEpD3bFj%2BcSR%2BCtUzK7xRLZR1kbWLG2nw39ZZy2dJitVlaXkp0usIr5mhr9reJk9dJpFduoelrcqG0RQw3sO9uJoLo0URP%2BvEJURTHIvqp6q05H29A3g7R1OXF3hHRILN2l4mRZxWUVyhVWY2qIImYDxLVrJhPEaZqkESffCFHEhRsHqZjJKubGg%2Ffa0JXe2srcV0RRx7QmJVrFHFE1dIBVnEi3IckqZgtmwJvqdxLgfE3cmLuuChS4%2FPg0DNsP7m620zVLcmT7JCemSj5eNQfLVQ16xipOUBHm4t9UFYjW%2FVScVStLbein9hrM8IWzBV1rLGSCHC4k1VThmtLFRGG3JunJw0Nk5ql1T2LEvpzCPnsR1NeahLf%2FdwLVzq%2B6dEtdLxsKBCZoMvO8v%2BO1cwlUO%2B0K7%2BgK033cWB1LtCvQJI0O%2BEO8dhaLU8V88dw%2FMOb8wdpKZ6cGEDvWZLxhUwQaMzpq1TOmm3i8O0EtpJs4bDHzyeKfRyqoBVH4o7PD7ir0FA32et2SmiXxw4H5r9pQ6XUa7I9erAmBYI%2F1eopdSioSyAu59GkutxuLiiPvEpUvZNrsrL5SpN%2FvSUFSp%2BJ8z8xsB3Z7MbLEKP8n%2BkZpFWWUUoVH405vQiqad8CaRj4ykJCpG7ViTaUNnS5kdO4B6Iw9MfO4Ftp9rWIC89SjLGaidf8El297jssiR7YLPJ99WhwEtuIMkknDwPaCzNH5CUbngFe58lvFbgxQABuy85O1MIGkpxeEeMAZKmDV8a9t6IJNW5b9TgpvY2qI2vWgQAH7mwEGq175GeaP7B0jDYCzVMW2LqzDyaOXtiz1TQMNtZALtLKK%2F85ibv4ss5jb%2FvbXMHGkdfYxxJKvByiYgQh16dLqTzD322krhx4bLnBWuhvVnUzuYxX7qahYlcdM2b%2Ft6kjI%2FrF1Or9Kr0wkmIIqdJqagQJ3MLpjmaKR%2BKsaO2MSyjNoAu%2B6IMT5YzTb8fKDzaeljStOcsR%2F%2BgGmWNnyJyDxd5w5A4nveP5xgMnrmxeioLk5ZqCrPn0F8n74J8kiBV30RjL1BpHZS5eZY5SpJYdANE4J%2BCLQFkUG2pOLjuQIInAbabhTkD0QjyyB240kfukFTOJvR2MS%2F5KXRj44EgfXr%2F%2FChj4dqylot1PiaVu%2F7T1FBcytWWoQBNpYRX8itdXB7fxAyOGxdVkytbW6djxgcWDvwtmAxVn30hDRMNcnUkxPIyVVAdvTjgDy1defgyy2fZUnmrE4sGzZDNwFDNSWPeGYLOqAftgFrHQwIx%2BTTWgcqP17GqRxZomDGRkYBngc3P7Xo6AJcGRflTkbFzbS7QaMTmGQMIZ2zV8NeZzR%2BV6ZZxTjcXD7hS8xjztQ0PGXASiOpwkhRrlMkeGbgm4JHoU0Tu30qsCzJYBUAg7UNkYJZIyRpWOMZxhaO6fTeslPm2A9n3woig%2BBBQeZlHRVCi7tGSwGYNht%2BmIP5PWYrDLRvKAH%2FrDBg0ErsmncHV8AYp1s%2BXAWB4sqaODlJJi5Z%2Feh1yCvM379ioGWHe6i13NAWcQou3kuoexmfwrKNaUsnq4IZVEqKn%2FBlkY%2B%2BLq7r2Y8rrse2vs%2BfV3miqD%2FZWrFpv4smp9ilJ0EzNh7YAWkbNa8h1loldd1hZTd%2Fzam7JcDtIUTn36Px5wtMCRPjXKZjzOG12y%2F9uztATk7%2FpP3QxRz188irL07fzkBenfHhe9AjORD1lZdoAnDxYK5A1fsP4OkTc%2FYwIL5cjtI2tXfBgBpc1x7%2BKisVJ04l%2FXAJD4zRLMA2XCkDJL2yWAiC5CK11pzpF23tB9ovO2xGSGetMzM8hrGBIaZBzDXyecgZ0dOmBXGBL%2BWNys%2Fg%2FSzbSwUOcycRspcs8YW7mb1kl2QfaNKu8tNsK%2Fu5CBYVSfNFAD7rEn9cOqQ6TbmN1LUlaatzaYdc7h2um0ji6FF%2B3MN9FO9vHVvJmmivbR1fPmaDEoF5mdrys8P6uZgfn5Q58VNsnlJ3X1sNDrxbCqqWJicRj54eq75dChoi0e8lBTiqDJS9ShuGYuYb9c3Uis7Ayvr9v8FsnNScmqIr24aN5f%2B11EwVj%2FRKwM4FsO4a6hbnQmMpRmMKGCsDq5YGg%2B5mR2XIJvW0xePjLahi921ZeM2nhL5ROpXW%2F9AF7aVWI%2BZz5sF0Koz6yE3h5%2FysaDdu7Y%2FJOfKN%2FAY9NcoqpsnCYDqkUooaU8ID1quM%2F50GdcZD36HObbiVG%2BuM95X2xaT8ymaaxd7ZL4VdJgwZfkoM9D%2FmB8F2Tn04WyhCXa%2B%2BMM1yM5xn%2B8zgI6VDfbNYYcnBu%2Bu%2FsdTkJ4jpNQwUI2eWzf9BOmZeuF1kQfNaTSA6mOvwdKqxeVc09vzEHMvN%2ByC4tiGko%2B8isbsC1xM4tinCl5cfcmG5NDCnprklKuXNCXdKOLfnPTEihx9kVm2XVKfxMSkvqi9AhnrKk5122dLvkiLcgRIzqQeadX73Jbt53fvuLBn47l5FeeXb3igOLmviITHcDYdmIIcQ9HqfY8NQ8fiR6ine6OUP5IgU7EtFZUdyU8jHxz95VMf1oKGetJ9%2FUNcDVmzW3EZ7iyKv6e8LDbrp99bNhuyf%2BDOV5gXN20oAPyXG%2F78FOD%2FWOEngIhxnhQY60exDKt3t611yOsHEIb8gkbLE7eXh8zoH1x17Tpop3N6NPAmVn2myMYl2i5TY%2FXCDLrphhdTCB6lxKD5NYZ0ozF%2FefUowPwpBy8JHPNz1cjEdWsy4%2BDSfSaRKb%2B7ohESf%2BQifUQp3Xk3JL58ovQqIP7465N5GzX5ZEiTKQXzGikm6LHkg6e%2Fgbwf3boDo2DJ988B3sunL4zhqvKAakBBXPXzZIN1pFLnmGEerv6G64l77wwZ7dRm3dpziDvkyisXODufX0V3UBt1n2H%2BxphpOubngV6Q9IOHjWCuLfsx3qwkn6mIJxXZpz0hXns4xFdkC04KkRZUVmkjXfPWu0jXvDU%2BBeWZVuU99bW4Ks%2FBc%2B7Jh9PIB0%2FLD3bgEfB0EW0B49wiZ%2BdCkTKD1pE2zGRsaH%2Fg3He2jITEHLH8BNP7%2BFDIyxOld4KeefwPaSLHy2lsOyvbsEzAXOvgwvYXWJZHLqoTWSrYPxEwUz721hnAzLSJiWA3nWyYIbZNZOgVpygmaAXeW%2BmE1By485wIqalMe1jgFFEXGKICF2hcZ%2Fzddm0z4K%2BjS5zMd5uMQTm6Sw5SpSYCR3x04E%2BQv5mvz2VBVvI3O8ffUycngVF4UlIMz99ykTEowYBuwDxcfR7yd0zvzTrm9w5woFXehorUDtyBSDb4brv2AuS4o0snmdNr%2Fg72aALT0FSvo189DTk%2B9pCHhWHJL1mA4%2FL7J2aRuXcynUXS54BADHSzikkCdbuL0UA7XcSg43TQrzfcB0n%2BeNJ6neQnOppWdv2kar%2BTFPZ13XFZNRR2ueHyCKWw30eN6RZNVFTYTel96X5Sdidhfi8alUY%2BeH6fuDQC8DtrzQxoIw7PCaplBSx9kSn%2FOrWxu27jx%2F%2FdjUQ%2BjbFHf7TKfFHS2B36bq4NNdICMdzRDwBy59ygwH4uKy%2BRclmSfFQ0LbBr3tgJ%2BuucRTKQnc%2FeUJG3VjXUKi%2FrrsF%2BySe3NsDuOuvb4Qxw4a40WGN3vZ0HRl%2BpYILM1R7tlRVhd2o4XyDk0bNFkKNjD13W4%2FIS11zLhw5mgmPn0fs2A46S87BeLC6LGF314%2FxUAHr8yn5I0oyibTpJtbNujYC79pHDXXkmNXSqIHIEXJRoMO%2BZpgz96MA7kICZr5NVPKZGwI9%2FSIFFdvyXM0NcrGhFPJ9zcwXFHKpjXns%2FBfJv6OkPdf79KdGUf1bGv63RSgEVmiygZzO01z0lJ36fRj54hn10cQSYazOv7Ra4oBzNNutZ9QAKl7hH2GYJlDenF3bAtKF5WVx7lXe%2FTWRP6GZfWSvBvnRI%2FkOmtHn377fb0PnptGRtf0TgREtMdAQUPRfWuSH5pQbRKj2ulfTA7KBzx9BQGa91uXoARXKpdoaoH9yQtK0clpK7fVSHkHkqnvlLOzK1gNj64PADkETpaUdFY2xREr27KQaQaOT2PJEjbiKDGco0izfl0NEvK7g3N4d6hMWzxqHl653wpcyUg9tlvqBoxMXwA5qg61JInYyicWHmadT5z21fw9o1bt3ngDpzWJrF5uWrVwUMnccMLl2yF3JnSt8EhjmvItOinWgT7ROY9pp0Uj9oKCvV%2FgbA4SxsZfK%2BZoo5C88PICycmIpKX%2B6ZRj749zVVC74CLMyuXCdwqUR7IZnFtWbDmEPaQYdUvsy9c01qYMlEe5WhMrahHBetxlg6pAUOyVzsT1OFOyHbo7n%2B6RJsXsf01udYvubV94J%2FqbFoOU8xbZQsYAdoxLDHGeJYYNimj4%2FCopd7%2BU7DTlNWyx%2Bu%2Fg68bM14eRBvWq7qTFKKejAkrtY1erha9%2F6PcpM0%2Fe6PoB8d%2BQuc7fS3QBh0SUcafVNCZpiHq9%2Fk%2B1E782fJtyMgTasay2Cpyz50ROBrOsPUXnfMZb8Z7Vw3lOs1JwSa4Guw6rMDsNRlHwwCl86FmJqdBexvYDDmYPjCfEFHyNfsSjrL6LtoGCgbqj3w7yQGlemnwgJ%2FylS%2FZYbCQncKSjWwMNAj0mL5H5aPcMc%3D";
      
      private var localTestBattleStrNow:String = null;
      
      private var localTestAssets:String = "E:/workspace/PirateDev/assets/";
      
      public function Battle()
      {
         var _loc1_:UISprite = null;
         var _loc2_:UISprite = null;
         super();
         AppFacade.instance.sendNotification(NoticeConst.BattleBegin);
         this._gridLayer = new Sprite();
         this.addChild(this._gridLayer);
         SourceManager.mode = SourceManager.MODE_ONLINE;
         this.build();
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

