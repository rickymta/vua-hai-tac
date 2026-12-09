package
{
   import MVC.controler.RequestBattleListDataCommand;
   import MVC.controler.RequestOneBattleDataCommand;
   import MVC.controler.ShowWordCommand;
   import MVC.model.TeamWarDataProxy;
   import MVC.view.WarMainMediator;
   import MVC.view.WarMediator;
   import MVC.view.WarPreLoadMediator;
   import display.grid.BattleGridOfTW;
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.data.battle.TeamWarModuleParams;
   import game.modules.battle.BattleConst;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.IModulePart;
   import game.net.BabelTimeSocket;
   import manager.ConfigerManagerOfTW;
   import manager.RenderManagerTW;
   import manager.SourceManagerOfTW;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import util.DisplayHelper;
   
   public class TeamWar extends UISprite implements IModulePart, IModule
   {
      
      private var _warlayer:UISprite;
      
      private var _textInfoLayer:UISprite;
      
      private var _backGroundLayer:UISprite;
      
      private var _top:UISprite;
      
      private var _grid1:BattleGridOfTW;
      
      private var _grid2:BattleGridOfTW;
      
      private var _grid3:BattleGridOfTW;
      
      private var _hasIni:Boolean;
      
      private var _verson:String = "2012-5-9 22:17:44";
      
      public function TeamWar()
      {
         super();
         ConfigerManagerOfTW.mode = ConfigerManagerOfTW.MODE_RELEASE;
         if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_DEBUG)
         {
            this.show(null);
         }
      }
      
      public function init() : void
      {
      }
      
      protected function onStage(param1:Event) : void
      {
         this.removeEventListener(Event.ADDED_TO_STAGE,this.onStage);
         this.ini();
      }
      
      private function ini() : void
      {
         if(!this._hasIni)
         {
            this._hasIni = true;
            if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_DEBUG)
            {
               BabelTimeSocket.getInstance().amfType = 3;
               BabelTimeSocket.getInstance().useEncrypt = true;
               Config.mainAssetsPath = "D:/sun/workSpace/assets/";
               DataLoader.BASEURL = Config.mainAssetsPath;
               PopUpCenter.init(this);
               Core.stg = this.stage;
            }
            var _loc1_:Object = {};
            this.addGrid();
            this._backGroundLayer = new UISprite();
            this.addChild(this._backGroundLayer);
            SourceManagerOfTW.instance.backGroundLayer = this._backGroundLayer;
            this._warlayer = new UISprite();
            this.addChild(this._warlayer);
            this._textInfoLayer = new UISprite();
            this.addChild(this._textInfoLayer);
            this._top = new UISprite();
            this.addChild(this._top);
            SourceManagerOfTW.instance.grid1 = this._grid1;
            SourceManagerOfTW.instance.grid2 = this._grid2;
            SourceManagerOfTW.instance.grid3 = this._grid3;
            SourceManagerOfTW.instance.warlayer = this._warlayer;
            SourceManagerOfTW.instance.textlayer = this._textInfoLayer;
            SourceManagerOfTW.instance.toplayer = this._top;
            var _loc2_:WarMainMediator = new WarMainMediator();
            _loc2_.WarEndCallBack = this.onWarComplete;
            var _loc3_:TeamWarDataProxy = new TeamWarDataProxy();
            AppFacade.instance.registerProxy(_loc3_);
            _loc3_.requestBattleListData(1);
            var _loc4_:uint = _loc3_.battleList.musicid;
            AppFacade.instance.sendNotification(NoticeConst.PLAY_BGM,{"name":_loc4_});
            AppFacade.instance.registerMediator(_loc2_);
            AppFacade.instance.registerMediator(new WarPreLoadMediator());
            AppFacade.instance.registerCommand(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA,RequestOneBattleDataCommand);
            AppFacade.instance.registerCommand(NOTIFACATION_NAMES.GET_WAR_BATTLE_LIST,RequestBattleListDataCommand);
            AppFacade.instance.registerCommand(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS,ShowWordCommand);
            RenderManagerTW.instance.speedUp = true;
            RenderManagerTW.instance.startRender();
            if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_DEBUG)
            {
               BabelTimeSocket.getInstance().addEventListener(Event.CONNECT,this.onConnect);
               BabelTimeSocket.getInstance().connect("192.168.1.222",7777);
            }
            else
            {
               AppFacade.instance.sendNotification(NOTIFACATION_NAMES.WAR_START_PRELOAD);
            }
            return;
         }
      }
      
      private function addGrid() : void
      {
         this._grid1 = new BattleGridOfTW();
         this._grid1.createArea(8,3,400,140);
         this._grid2 = new BattleGridOfTW();
         this._grid2.createArea(8,3,400,300);
         this._grid3 = new BattleGridOfTW();
         this._grid3.createArea(8,3,400,460);
         SourceManagerOfTW.instance.dispose();
      }
      
      private function onWarComplete() : void
      {
         if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_DEBUG)
         {
            BabelTimeSocket.getInstance().amfType = 3;
            BabelTimeSocket.getInstance().useEncrypt = true;
            Config.mainAssetsPath = "D:/sun/workSpace/assets/";
            DataLoader.BASEURL = Config.mainAssetsPath;
            PopUpCenter.init(this);
            Core.stg = this.stage;
         }
         var _loc1_:Object = {};
         if(this._grid1)
         {
            this._grid1 = null;
         }
         if(this._grid2)
         {
            this._grid2 = null;
         }
         if(this._grid3)
         {
            this._grid3 = null;
         }
         if(this._backGroundLayer)
         {
            DisplayHelper.removeFromStage(this._backGroundLayer);
            this._backGroundLayer.dispose();
            this._backGroundLayer = null;
         }
         if(this._warlayer)
         {
            DisplayHelper.removeFromStage(this._warlayer);
            this._warlayer.dispose();
            this._warlayer = null;
         }
         if(this._textInfoLayer)
         {
            DisplayHelper.removeFromStage(this._textInfoLayer);
            this._textInfoLayer.dispose();
            this._textInfoLayer = null;
         }
         if(this._top)
         {
            DisplayHelper.removeFromStage(this._top);
            this._top.dispose();
            this._top = null;
         }
         this._hasIni = false;
         AppFacade.instance.removeMediator(WarPreLoadMediator.NAME);
         AppFacade.instance.removeMediator(WarMediator.NAME);
         AppFacade.instance.removeMediator(WarMainMediator.NAME);
         AppFacade.instance.removeProxy(TeamWarDataProxy.NAME);
         AppFacade.instance.removeCommand(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA);
         AppFacade.instance.removeCommand(NOTIFACATION_NAMES.GET_WAR_BATTLE_LIST);
         AppFacade.instance.removeCommand(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS);
         BattleConst.isTeamWarBattle = false;
         AppFacade.instance.sendNotification(NoticeConst.TEAM_WAR_PLAY_END);
         GameScene.closeScene(GameScene.TEAMWAR);
         this.dispose();
      }
      
      protected function onConnect(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NOTIFACATION_NAMES.WAR_START_PRELOAD);
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:TeamWarModuleParams = null;
         if(!(param1 is TeamWarModuleParams) || param1 == null)
         {
            _loc2_ = new TeamWarModuleParams();
            _loc2_.battleString = "eJx1Vk1sG0UU9tazdjbGDSaUYNQkJKWt1TbFTUISQiTWoY0SiFBJCkWAmo69Y3vp/rE7TmOEaDdpoe0FFXFEwAGJAxJqORXEIQgJiUsvpUIEBXFIOHJEEaISb3bWuzbrrnac773vvXkz8968TWdKSFGC9WOdKaFHJ3qR2M+ZNYMiQTKwThLZ7e/Wtq9e377hbl+5mNLIMtHQSe4yDC67UBwlkvn8WAfaJ2Q07NBTwACBEumtbz6EtwNNdZdNW8dUNQ10OyOVNVxBsR5MKS6dm/cmFHsUUiaGwqVkj6MaFY3wdcSSNVVB7j9PpnW8clo1kNiFbXuW2KYkChCom7xVU605o2yCEGfb6FIp0ZeY02VhwMMwLA1TwpS/TGc8nVHTkdDNaVUnYuHOxhen12Ox7DJe8p1WKMyWtUxKDKpiTaV1kJ8Q5fmY9wj9NlEhrl0iS/xg3NkstvUlYpSq2HAIs4ZxALnXunNo9dbCISQcgUCb2X8h0FGgkmTFQobAnvgwN13DOfT7Cd9yY+mjGLfMS4IwDAHAcIQbXprOoT+HGobFr9dbDUclb9ZR37iQQ3/Vo8YwxGNjohzzt+SHeIp7vZ/Kob+LvtdvXX1NXvGnUbCgMT/GCzl0r9KIUd5aj6x83N9iOgfWasNy8JYcsZxgq+9RsKqbRsGyNAJyBvK+eE7VNMDdNq4QT0Br7y36xdSQX0pBqcxa6ObujENtYlRoVZRZbuFJ4YqqkUDMqgYlmqZWIGehdr9VrTtqCWsFb95p7AB340eP62VBmvWfb3n6fh1mLrUQO62THfdqnHOf5MLJmvXXd5omayY+XvGITKlm2wuwd9HPWCxZVako/3CF766MKdZE+QOe0JQFR1YX5QtnuaiYCnjKFzjbe141lKYFN2bcR6s1QyF2G6r/PNyidkRvWbVJOz2L0bSP/8doQ/EYbQgvRhv9UGu2Coqisl4T5blvwMuX/+AJCjMa8d0fJijid7Ap4xHHg00ZjEYMTz7ieLjl9KPzNmUgutowC1HH1lNaYP1YlDfO8DMPj8AnflU8YqBpj61MLy46plajfrwwSw0933ug3wM90da9K5qY3uMVJhcmGGM6XJgZAGJO12sGUU6Uy6RE4bIf9pKAYSlkrmKYNvFX8hNfyRA/6vvyI0H+72uSYe2EFVUinvdai0cn3KOeUNBhIyDApwxum4JWb375qVSlgO7W06pThW8REjKW6XgnjoQ+JKbZPWUtKM6+UYPsSwAbYV1tEsYUDBnGcRgzMGZZt3sefuZhvIhWp06iS88soKuLp0R5gR/fKwF6NUCvibK57qE3RLkke+iMKCsXPXRWlKufeagoyi9zOyXwLQeJqQbd482gcWhBkzACZAUedoBogJYDtBKgtwP0ToDeDZAbC+Gu4Gq4KNQmQm1HqO0MtQ+E2t0hfDCED4XwYVH+eZzDR0T5zrccPhrCx0LbvSHsS0y7jycm3cHEjMtS6B4Q5e95k3ZzITwUwiNQKW6e/QzzmnFHoWK+uuuOoduvuxNIcCcRghJxpyDBgpC2iVPTaDyF4UuFpaQAL9p00CZFmzUIyN6iDbW2uSwVK/C3v0uvQTnPKSgj0bpFUCIF3YSsSBIrtb3sX6Uum5RMW3Gap/LJnbg7L8WZuqGo+ArqK+496ytqQh9oUiPD+dFxJArCf33tepU=";
            _loc2_.hid = 10029214;
            if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_RELEASE)
            {
               if(param1 == null)
               {
                  throw new Error("团战传入参数为空错误!找 邓万英::bug id : 2012-3-22 20:51:05");
               }
               throw new Error("团战传入参数不是TeamWarModuleParams类型!找 邓万英" + param1.toString() + "::bug id : 2012-3-22 20:52:04");
            }
         }
         else
         {
            _loc2_ = param1 as TeamWarModuleParams;
         }
         SourceManagerOfTW.instance.battledata = _loc2_;
         if(this.stage)
         {
            this.ini();
         }
         else
         {
            this.addEventListener(Event.ADDED_TO_STAGE,this.onStage);
         }
      }
      
      public function close() : void
      {
         this.dispose();
      }
      
      override public function dispose() : void
      {
         this._hasIni = false;
         RenderManagerTW.instance.dispose();
         SourceManagerOfTW.instance.dispose();
         this._grid1 && this._grid1.reset();
         this._grid2 && this._grid2.reset();
         this._grid3 && this._grid3.reset();
         this.graphics.clear();
         super.dispose();
      }
      
      override public function get isLive() : Boolean
      {
         return false;
      }
      
      override public function set isLive(param1:Boolean) : void
      {
         super.isLive = param1;
      }
   }
}

