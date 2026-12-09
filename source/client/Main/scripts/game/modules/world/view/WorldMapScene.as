package game.modules.world.view
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.MouseManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.task.autoway.MapLine;
   import game.modules.task.guide.GuideTools;
   import game.modules.world.mediator.WorldMapSceneMediator;
   import game.modules.world.view.com.WordSceneMiddle;
   import game.modules.world.view.events.WorldEvent;
   import game.modules.world.view.tips.WorldMapItemTips;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.CountTimer;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WorldMapScene extends UISprite implements IModulePart
   {
      
      private var _mapMediator:WorldMapSceneMediator;
      
      private var _container:UISprite;
      
      private var _bgC:UISprite;
      
      private var _mapWidth:int;
      
      private var _mapHeight:int;
      
      private var _dx:int;
      
      private var _dy:int;
      
      private var _bgBmp:Bitmap;
      
      private var _lbl1:Label;
      
      private var _moveBg:UISprite;
      
      private var _icon:AutoLoadBmp;
      
      private var _timerPane:UISprite;
      
      private var _prvEffect:Sprite;
      
      private var _movePanel:TownMovePanel;
      
      private var _btnReturn:ImgButton;
      
      public var sceneMiddle:WordSceneMiddle;
      
      public var lbltimes:Label;
      
      public var timers:CountTimer;
      
      public var mapid:int;
      
      public function WorldMapScene()
      {
         super();
         this.init();
         this._mapMediator = new WorldMapSceneMediator(null,this);
         this.isLive = false;
      }
      
      private function init() : void
      {
         this._container = new UISprite();
         addChild(this._container);
         this._bgC = new UISprite();
         this._container.addChild(this._bgC);
         this.sceneMiddle = new WordSceneMiddle();
         this.sceneMiddle.mouseEnabled = false;
         this._container.addChild(this.sceneMiddle);
         this._prvEffect = new Sprite();
         this._prvEffect.mouseChildren = false;
         this._prvEffect.mouseEnabled = false;
         this._container.addChild(this._prvEffect);
         this._icon = new AutoLoadBmp();
         this._icon.setUrl("bitmaps/world/worldMapIcon.png");
         addChild(this._icon);
         this._timerPane = new UISprite();
         addChild(this._timerPane);
         var _loc1_:UISkin = UIManager.getUISkin("level_bg");
         _loc1_.width = 141;
         this._timerPane.addChild(_loc1_);
         this._lbl1 = new Label(Globalization.qianrulengque,TextFormatLib.format_0xFFB932_12px);
         this._timerPane.addChild(this._lbl1);
         this._lbl1.x = 5;
         this.lbltimes = new Label("00:00:00",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.lbltimes.y = this._lbl1.y;
         this.lbltimes.x = this._lbl1.x + 65;
         this._timerPane.addChild(this.lbltimes);
         this._btnReturn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._btnReturn.x = 160;
         this._btnReturn.y = -35;
         this._timerPane.addChild(this._btnReturn);
         this._btnReturn.addEventListener(MouseEvent.CLICK,this.clickReturn);
         this._bgBmp = new Bitmap();
         this._bgC.addChild(this._bgBmp);
         this._bgC.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this._movePanel = new TownMovePanel();
         addChild(this._movePanel);
         this._moveBg = new UISprite();
         this._moveBg.addChild(new Bitmap(new BitmapData(1,1,false,0)));
         this._moveBg.alpha = 0.3;
         this.timers = new CountTimer();
         this.timers.addEventListener(CountTimer.EVENT_TIMER,this.timerEvent);
         this.sceneMiddle.addEventListener(WorldEvent.switchMap,this.switchMapHandler);
         this.sceneMiddle.addEventListener(WorldEvent.lookAt,this.lookAtHandler);
         this.stageResize();
      }
      
      private function lookAtHandler(param1:WorldEvent) : void
      {
         stopDrag();
         this.resetPos(param1.data.np);
      }
      
      private function switchMapHandler(param1:WorldEvent) : void
      {
         var toExitId:int;
         var np:Point;
         var event:WorldEvent = param1;
         WorldMapItemTips.instance.hide();
         this.mapid = event.data.mapid;
         toExitId = int(event.data.exitid);
         this.sceneMiddle.show(this.mapid);
         this.setBgMap();
         np = this.sceneMiddle.addHeroToExit(toExitId,function():void
         {
         });
         this.resetPos(np);
         if(MapLine.instance.isRun)
         {
            MapLine.instance.walkNext();
         }
      }
      
      private function clearEffect() : void
      {
         var _loc1_:MovieClip = null;
         while(this._prvEffect.numChildren)
         {
            _loc1_ = this._prvEffect.removeChildAt(0) as MovieClip;
            if(_loc1_)
            {
               _loc1_.stop();
            }
         }
      }
      
      private function checkGuide() : void
      {
         if(GuideManager.getInstance().isGuide(Step.WORLDMAP))
         {
            AppFacade.instance.sendNotification(NoticeConst.START_TALK,GuideTools.worldTalkId);
         }
         else
         {
            this.talkEnd();
         }
      }
      
      private function setBgMap() : void
      {
         if(this._bgBmp.bitmapData)
         {
            this._bgBmp.bitmapData.dispose();
            this._bgBmp.bitmapData = null;
         }
         this.stopDragMap();
         this._bgBmp.bitmapData = AssetManager.getImgData("world.worldmapbg" + this.mapid);
         this._mapHeight = this._bgBmp.height;
         this._mapWidth = this._bgBmp.width;
         this.clearEffect();
         var _loc1_:int = this.mapid;
         if(_loc1_ == 3)
         {
            _loc1_ = 2;
         }
         this._prvEffect.addChild(AssetManager.getMc("world.worldmappv" + _loc1_));
      }
      
      private function timerEvent(param1:Event) : void
      {
         this.lbltimes.text = this.timers.nextTimeFormat;
      }
      
      private function clickReturn(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
         AppFacade.instance.sendNotification(NoticeConst.RETURN_GAMESCENE);
      }
      
      private function mouseDown(param1:Event) : void
      {
         this._container.startDrag(false,new Rectangle(Core.stgW - this._mapWidth,Core.stgH - this._mapHeight,this._mapWidth - Core.stgW,this._mapHeight - Core.stgH));
         Core.stg.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
         MouseManager.ins.setState(MouseManager.state_drag);
      }
      
      private function stopDragMap() : void
      {
         MouseManager.ins.setState(MouseManager.state_none);
         this._container.stopDrag();
         Core.stg.removeEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
      }
      
      private function mouseUp(param1:Event) : void
      {
         this.stopDragMap();
      }
      
      private function resetPos(param1:Point) : void
      {
         this._container.x = Core.absX - param1.x >> 0;
         this._container.y = Core.absY - param1.y >> 0;
         this._container.x > 0 && (this._container.x = 0);
         this._container.y > 0 && (this._container.y = 0);
         if(this._container.x < Core.stgW - this._mapWidth)
         {
            this._container.x = Core.stgW - this._mapWidth;
         }
         if(this._container.y < Core.stgH - this._mapHeight)
         {
            this._container.y = Core.stgH - this._mapHeight;
         }
      }
      
      private function resetPosForHero() : void
      {
         var _loc1_:Point = this.sceneMiddle.addHeroHeader(MainData.getInstance().userData.last_town_id);
         if(!_loc1_)
         {
            this._container.x = 0;
            this._container.y = 0;
            return;
         }
         this.resetPos(_loc1_);
      }
      
      private function clear() : void
      {
         this.timers.stop();
         if(this._bgBmp.bitmapData)
         {
            this._bgBmp.bitmapData.dispose();
            this._bgBmp.bitmapData = null;
         }
         this.stopDragMap();
      }
      
      public function show(param1:Object) : void
      {
         AppFacade.instance.registerMediator(this._mapMediator);
         var _loc2_:int = MainData.getInstance().userData.last_town_id;
         var _loc3_:XML = XmlManager.townConf[_loc2_];
         this.mapid = _loc3_.@mapid;
         this.setBgMap();
         this.sceneMiddle.visible = false;
         this.sceneMiddle.initListMc(this.mapid);
         var _loc4_:Point = this.sceneMiddle.getHeroHeaderNp(MainData.getInstance().userData.last_town_id);
         (_loc4_) && this.resetPos(_loc4_);
      }
      
      public function updateRes(param1:Object) : void
      {
         this.sceneMiddle.updateRes(param1);
      }
      
      public function showMapInfo(param1:Object) : void
      {
         this.sceneMiddle.visible = true;
         var _loc2_:int = MainData.getInstance().userData.moveCdTimes - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ > 0)
         {
            this.timers.start(_loc2_);
         }
         else
         {
            this.lbltimes.text = "00:00:00";
         }
         this.sceneMiddle.initHeaderMc();
         this.sceneMiddle.mapData = param1;
         this.sceneMiddle.show(this.mapid);
         this.resetPosForHero();
         this.checkGuide();
         WorldMapItemTips.instance.hide();
      }
      
      public function runMoving(param1:int) : void
      {
         this.sceneMiddle.lock = true;
         this.addChild(this._moveBg);
         this.addChild(this._movePanel);
         this.stageResize();
         this._movePanel.showMove(param1,this.runMoveComplete);
      }
      
      public function runMoveComplete(param1:int) : void
      {
         if(this._moveBg.parent)
         {
            this._moveBg.parent.removeChild(this._moveBg);
         }
         if(this._movePanel.parent)
         {
            this._movePanel.parent.removeChild(this._movePanel);
         }
         this.sceneMiddle.lock = false;
         AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,param1);
      }
      
      public function talkEnd() : void
      {
         if(MapLine.instance.isRun)
         {
            MapLine.instance.walkNext();
         }
      }
      
      public function close() : void
      {
         this.clear();
         this.sceneMiddle.close();
         AppFacade.instance.removeMediator(WorldMapSceneMediator.NAME);
      }
      
      public function stageResize() : void
      {
         if(this._movePanel.parent)
         {
            this._movePanel.x = Core.stgW / 2 >> 0;
            this._movePanel.y = Core.stgH / 2 >> 0;
            this._moveBg.width = Core.stgW;
            this._moveBg.height = Core.stgH;
         }
         this._icon.x = Core.stgW - 130;
         this._icon.y = 10;
         this._timerPane.x = Core.stgW - 260;
         this._timerPane.y = Core.stgH - 60;
      }
      
      override public function dispose() : void
      {
         WorldMapItemTips.instance.hide();
         this.clear();
         this.sceneMiddle.close();
         AppFacade.instance.removeMediator(WorldMapSceneMediator.NAME);
         super.dispose();
         this._mapMediator._view = null;
         this._mapMediator = null;
      }
   }
}

