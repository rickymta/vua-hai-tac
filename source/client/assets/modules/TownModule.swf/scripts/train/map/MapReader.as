package train.map
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Endian;
   import flash.utils.clearTimeout;
   import game.data.MainData;
   import game.manager.GlobalDataManager;
   import game.manager.UrlManager;
   import game.modules.town.MapId;
   import game.modules.town.TownUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.DataLoader;
   import train.SceneVars;
   import train.com.extra.MapUtil;
   import train.map.astarHelp.AStar;
   import train.map.astarHelp.Grid;
   import train.map.player.MyRole;
   import util.Globalization;
   
   public class MapReader extends Sprite
   {
      
      public static var tileW:int = 30;
      
      public static var tileH:int = 30;
      
      private var _mapData:ByteArray;
      
      private var _playShowKey:uint;
      
      private var _fgArr:Array;
      
      private var _filesArr:Array = [];
      
      private var s_mapBack:Bitmap;
      
      private var s_mapTop:Bitmap;
      
      private var _s_mapLow:Bitmap;
      
      private var _mapSwfLoader:MapSwfLoader;
      
      private var _debugMode:Boolean = false;
      
      protected var logX:int = 30;
      
      protected var logY:int = 30;
      
      protected var willSort:Dictionary;
      
      public var mapId:int = 0;
      
      public var mapWidth:int = 0;
      
      public var mapHeight:int = 0;
      
      public var dic_hitexit:Object;
      
      public var dic_hitTownTeamTeleportExit:Object;
      
      public var dic_exit:Object;
      
      public var hinder:Object;
      
      public var s_bg:Sprite;
      
      public var s_act:Sprite;
      
      public var s_prv:Sprite;
      
      public var s_debug:Sprite;
      
      public var locked:Boolean = true;
      
      public var tileCountW:int;
      
      public var tileCountH:int;
      
      public var grid:Grid;
      
      public var sortArr:Array = [];
      
      public var dic_Npc:Object;
      
      public var dic_NpcData:Object;
      
      public var dic_NpcCache:Object;
      
      public var dic_magic:Object;
      
      public var dic_group:Object;
      
      public var astarTools:AStar;
      
      public var dic_roles:Object;
      
      public var dic_townTeamElements:Object;
      
      public var dic_tileData:Object;
      
      public var dic_guildDefendBoss:Object;
      
      public var showElementTalkFlag:Boolean = false;
      
      public var currentTalk:Object;
      
      public var showElementTalkId:uint;
      
      public var mapName:String;
      
      public var s_ui:Sprite;
      
      public var s_staticUi1:Sprite;
      
      public var s_staticUi2:Sprite;
      
      public const townTeamMsgObj:Array = [];
      
      public function MapReader()
      {
         super();
         this.mouseEnabled = false;
         this.s_bg = new Sprite();
         this.s_bg.mouseChildren = false;
         addChild(this.s_bg);
         if(this._debugMode)
         {
            this.s_debug = new Sprite();
            this.s_debug.cacheAsBitmap = true;
            this.s_debug.mouseChildren = false;
            this.s_debug.mouseEnabled = false;
            addChild(this.s_debug);
         }
         this.s_act = new Sprite();
         this.s_act.mouseChildren = false;
         this.s_act.mouseEnabled = false;
         addChild(this.s_act);
         this.s_prv = new Sprite();
         this.s_prv.mouseChildren = false;
         this.s_prv.mouseEnabled = false;
         addChild(this.s_prv);
         this.s_ui = new Sprite();
         this.s_ui.mouseChildren = false;
         this.s_ui.mouseEnabled = false;
         addChild(this.s_ui);
         this.s_ui.addChild(SceneVars.iconClick);
         this.s_staticUi1 = new Sprite();
         this.addChild(this.s_staticUi1);
         this.s_staticUi2 = new Sprite();
         this.addChild(this.s_staticUi2);
         this.s_staticUi2.mouseChildren = this.s_staticUi2.mouseEnabled = false;
         this.grid = new Grid();
         this.astarTools = new AStar();
         this.astarTools.initGrid(this.grid);
      }
      
      private function clearAllThing(param1:Boolean = false) : void
      {
         var _loc2_:IThing = null;
         var _loc3_:IThing = null;
         var _loc4_:IThing = null;
         var _loc5_:IThing = null;
         var _loc6_:IThing = null;
         for each(_loc2_ in this.dic_Npc)
         {
            DisplayObject(_loc2_).parent && DisplayObject(_loc2_).parent.removeChild(_loc2_ as DisplayObject);
            _loc2_.dispose();
         }
         for each(_loc3_ in this.dic_roles)
         {
            if(param1 || !(_loc3_ is MyRole))
            {
               DisplayObject(_loc3_).parent && DisplayObject(_loc3_).parent.removeChild(_loc3_ as DisplayObject);
               _loc3_.dispose();
            }
         }
         for each(_loc4_ in this.dic_exit)
         {
            DisplayObject(_loc4_).parent && DisplayObject(_loc4_).parent.removeChild(_loc4_ as DisplayObject);
            _loc4_.dispose();
         }
         for each(_loc5_ in this.dic_townTeamElements)
         {
            DisplayObject(_loc5_).parent && DisplayObject(_loc5_).parent.removeChild(_loc5_ as DisplayObject);
            _loc5_.dispose();
         }
         for each(_loc6_ in this.dic_guildDefendBoss)
         {
            DisplayObject(_loc6_).parent && DisplayObject(_loc6_).parent.removeChild(_loc6_ as DisplayObject);
            _loc6_.dispose();
         }
      }
      
      private function startLoadData() : void
      {
         this._filesArr.push(UrlManager.getMapData(this.mapId),UrlManager.getMiniMapFile(this.mapId));
         this._filesArr = this._filesArr.concat(MainData.getInstance().taskData.getTaskEffect(this.mapId));
         Core.dataLib.load(this._filesArr,this.mapDataComplete,this.onMapLoading);
      }
      
      private function onMapLoading() : void
      {
         var _loc1_:int = int(Core.dataLib.proPercent);
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[MapId.loadingTips,_loc1_]);
      }
      
      private function mapDataComplete() : void
      {
         var _loc5_:int = 0;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[MapId.loadingTips,100]);
         var _loc1_:ByteArray = Core.dataLib.getByteArray(UrlManager.getMapData(this.mapId));
         _loc1_.endian = Endian.LITTLE_ENDIAN;
         _loc1_.uncompress();
         _loc1_.readInt();
         this.mapName = _loc1_.readUTF();
         this.mapWidth = _loc1_.readInt();
         this.mapHeight = _loc1_.readInt();
         MapReader.tileW = _loc1_.readInt();
         MapReader.tileH = _loc1_.readInt();
         _loc1_.readInt();
         _loc1_.readInt();
         this.tileCountW = _loc1_.readInt();
         this.tileCountH = _loc1_.readInt();
         MapUtil.initData(MapReader.tileW,MapReader.tileH);
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc2_ < this.tileCountW)
         {
            _loc3_ = 0;
            while(_loc3_ < this.tileCountH)
            {
               _loc5_ = _loc1_.readByte();
               _loc5_ == 1 && (this.hinder[_loc2_ + "," + _loc3_] = true);
               if(this._debugMode)
               {
                  _loc6_ = MapUtil.os_tileToAbs(_loc2_,_loc3_);
                  this.s_debug.graphics.lineStyle(0,0,1);
                  _loc5_ == 1 && this.s_debug.graphics.beginFill(16711680,0.5);
                  _loc5_ == 2 && this.s_debug.graphics.beginFill(16777215,0.5);
                  this.s_debug.graphics.drawRect(_loc6_.x,_loc6_.y,MapReader.tileW,MapReader.tileH);
                  this.s_debug.graphics.endFill();
               }
               _loc3_++;
            }
            _loc2_++;
         }
         this.grid.initData(this.hinder,this.tileCountW,this.tileCountH);
         var _loc4_:Bitmap = Core.dataLib.getImg(UrlManager.getMiniMapFile(this.mapId));
         _loc4_.width = this.mapWidth;
         _loc4_.height = this.mapHeight;
         this.s_bg.addChild(_loc4_);
         this.locked = false;
         this.runHandler();
         MainData.getInstance().taskData.stopEffect(this.mapId);
         this.loadMapSwf();
         SceneVars.control.sendEnter(this.mapId,this.logX,this.logY);
         if(!this.grid.checkNode(this.logX,this.logY) || !this.grid.getNode(this.logX,this.logY).walkable)
         {
            _loc7_ = TownUtil.getLoginPos(this.mapId);
            GlobalDataManager.instance.heroInfo.mapid = this.mapId;
            GlobalDataManager.instance.heroInfo.tx = _loc7_.x;
            GlobalDataManager.instance.heroInfo.ty = _loc7_.y;
            this.logX = _loc7_.x;
            this.logY = _loc7_.y;
         }
         if(SceneVars.isSingle)
         {
            this.loadedComplete();
         }
      }
      
      private function loadMapSwf() : void
      {
         this._mapSwfLoader = new MapSwfLoader();
         this._mapSwfLoader.appDomain = new ApplicationDomain(ApplicationDomain.currentDomain);
         this._mapSwfLoader.fnComplete = this.loadMapSwfComplete;
         this._mapSwfLoader.load(new URLRequest(DataLoader.BASEURL + UrlManager.getMapSwf(this.mapId)));
      }
      
      private function loadMapSwfComplete() : void
      {
         this.s_bg.removeChildAt(0);
         var _loc1_:ApplicationDomain = this._mapSwfLoader.appDomain;
         var _loc2_:Class = _loc1_.getDefinition("back") as Class;
         this.s_mapBack = new Bitmap(new _loc2_());
         this.s_bg.addChildAt(this.s_mapBack,0);
         if(_loc1_.hasDefinition("low"))
         {
            _loc2_ = _loc1_.getDefinition("low") as Class;
            this._s_mapLow = new Bitmap(new _loc2_());
            this.s_bg.addChildAt(this._s_mapLow,0);
         }
         if(_loc1_.hasDefinition("top"))
         {
            _loc2_ = _loc1_.getDefinition("top") as Class;
            this.s_mapTop = new Bitmap(new _loc2_());
            this.s_prv.addChildAt(this.s_mapTop,0);
            this.s_mapTop.y = this.mapHeight - this.s_mapTop.height;
         }
         var _loc3_:int = MainData.getInstance().userData.isFirstGame ? 160 : 20;
         this._playShowKey = Core.frameAdv.delayedCall(_loc3_,this.playTownShow);
         this.updateBgPos();
      }
      
      private function playTownShow() : void
      {
         var _loc3_:Class = null;
         var _loc4_:MovieClip = null;
         var _loc1_:ApplicationDomain = this._mapSwfLoader.appDomain;
         var _loc2_:String = "town_inShowMc";
         if(_loc1_.hasDefinition(_loc2_))
         {
            _loc3_ = _loc1_.getDefinition(_loc2_) as Class;
            _loc4_ = new _loc3_() as MovieClip;
            _loc4_.mouseChildren = false;
            _loc4_.mouseEnabled = false;
            AppFacade.instance.sendNotification(NoticeConst.SHOWTIPS_MC,{
               "mc":_loc4_,
               "posy":0.25
            });
         }
      }
      
      public function updateBgPos() : void
      {
         if(!this._s_mapLow)
         {
            return;
         }
         var _loc1_:int = this.x * -0.1;
         _loc1_ != this._s_mapLow.x && (this._s_mapLow.x = _loc1_);
         var _loc2_:int = this.y * -0.1;
         _loc2_ != this._s_mapLow.y && (this._s_mapLow.y = _loc2_);
      }
      
      public function loadMap(param1:int, param2:int, param3:int) : void
      {
         this.locked = true;
         this.logX = param2;
         this.logY = param3;
         this.mapId = param1;
         this.clearMap();
         this.startLoadData();
      }
      
      public function runHandler() : void
      {
      }
      
      public function stopHandler() : void
      {
      }
      
      protected function clearMap() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         this.stopHandler();
         SceneVars.autoPathText.hide();
         SceneVars.iconClick.stop();
         while(this.s_bg.numChildren)
         {
            this.s_bg.removeChildAt(0);
         }
         this.clearAllThing();
         while(this.s_act.numChildren > 1)
         {
            _loc2_ = this.s_act.getChildAt(0) is MyRole ? 1 : 0;
            IThing(this.s_act.getChildAt(_loc2_)).dispose();
            this.s_act.removeChildAt(_loc2_);
         }
         while(this.s_prv.numChildren > 1)
         {
            this.s_prv.removeChildAt(0);
         }
         for each(_loc1_ in this._filesArr)
         {
            Core.dataLib.disposeData(_loc1_);
         }
         if(this.s_mapTop)
         {
            this.s_mapTop.bitmapData.dispose();
            this.s_mapTop = null;
         }
         if(this._s_mapLow)
         {
            this._s_mapLow.bitmapData.dispose();
            this._s_mapLow = null;
         }
         if(this.s_mapBack)
         {
            this.s_mapBack.bitmapData.dispose();
            this.s_mapBack = null;
         }
         Core.frameAdv.clearForId(this._playShowKey);
         this._mapSwfLoader && this._mapSwfLoader.clear();
         this.willSort = new Dictionary();
         this.dic_exit = {};
         this.hinder = {};
         this._filesArr = [];
         this._fgArr = [];
         this.dic_tileData = {};
         this.dic_NpcData = {};
         this.dic_NpcCache = {};
         this.dic_Npc = {};
         this.dic_group = {};
         this.dic_roles = {};
         this.dic_townTeamElements = {};
         this.dic_guildDefendBoss = {};
         this.townTeamMsgObj.length = 0;
         this.clearShowElementTalk();
         this.dic_magic = {};
         this.dic_hitexit = {};
         this.dic_hitTownTeamTeleportExit = {};
         this.sortArr.length = 0;
         this.dic_roles[SceneVars.me.info.uniqueId] = SceneVars.me;
         SceneVars.me.inView = false;
         SceneVars.me.clearAllEffect();
      }
      
      protected function clearMe() : void
      {
         this.dic_roles = {};
         this.dic_townTeamElements = {};
         this.dic_guildDefendBoss = {};
         this.townTeamMsgObj.length = 0;
         this.clearShowElementTalk();
         if(SceneVars.me)
         {
            SceneVars.me.parent.removeChild(SceneVars.me);
            SceneVars.me.dispose();
            SceneVars.me = null;
         }
      }
      
      public function enterMap() : void
      {
         this.loadedComplete();
      }
      
      protected function loadedComplete() : void
      {
         SceneVars.me.inView = true;
         SceneVars.camera.stageResize();
         AppFacade.instance.sendNotification(NoticeConst.TOWN_MAP_LOAD_COMPLETE);
         if(MainData.getInstance().userData.isAntiAddiction != 0 && Boolean(MainData.getInstance().userData.isFirst))
         {
            PopUpCenter.alertWin(Globalization.getString("preventWallow.17"),null,null,0,true);
            MainData.getInstance().userData.isFirst = false;
         }
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
         this.s_staticUi1.x = -param1;
         this.s_staticUi2.x = -param1;
      }
      
      public function clearShowElementTalk() : void
      {
         this.showElementTalkId && clearTimeout(this.showElementTalkId);
         this.showElementTalkId = 0;
      }
   }
}

