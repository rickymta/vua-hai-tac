package game.modules.world.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.world.WorldListConfInfo;
   import game.modules.world.mediator.PortShipSceneMediator;
   import game.modules.world.model.ShipInfo;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.com.AreaPage;
   import game.modules.world.view.com.InEffectPanel;
   import game.modules.world.view.com.PortPanel;
   import game.modules.world.view.com.PortShip;
   import game.modules.world.view.com.TitlePanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.NameTools;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   import util.time.TimeManager;
   
   public class PortShipScene extends UISprite implements IModulePart
   {
      
      public static var portId:int;
      
      private var sceneView:UISprite;
      
      private var uiView:UISprite;
      
      private var confList:Array;
      
      private var curConfInfo:WorldListConfInfo;
      
      public var resList:MovieClip;
      
      private var bgMc:MovieClip;
      
      public var areaPage:AreaPage;
      
      public var titlePanel:TitlePanel;
      
      private var m:PortShipSceneMediator;
      
      public var goButton:ImgButton;
      
      private var timer:Timer;
      
      public var portPanel:PortPanel;
      
      public var sp:UISprite;
      
      public var spriteTxt:Label;
      
      public var curTxt:Label;
      
      public var leaveTxt:Label;
      
      private var realTimerReturnResidue:RealTimer;
      
      public var isHas:Boolean;
      
      public function PortShipScene()
      {
         super();
         this.initConf();
         this.init();
         this.m = new PortShipSceneMediator(null,this);
         this.resetPos();
         this.isLive = false;
         this.timer = new Timer(1500);
         this.timer.addEventListener(TimerEvent.TIMER,this.checkSave);
      }
      
      public function resetPos() : void
      {
         this.titlePanel.x = Core.stgW - this.titlePanel.width - 10;
         this.areaPage.x = (Core.stgW - this.areaPage.width >> 1) - 40;
         this.areaPage.y = Core.stgH - 121 - 25;
         this.sceneView.x = Core.stgW - 1260 >> 1;
         this.portPanel.x = Core.stgW - this.portPanel.width - 15;
         this.portPanel.y = 400;
         this.sp.y = Core.stgH - 400;
      }
      
      private function initConf() : void
      {
         this.confList = [];
         var _loc1_:WorldListConfInfo = new WorldListConfInfo();
         _loc1_.clName = "word.shipList1";
         _loc1_.clbgName = "word.shipBg1";
         this.confList.push(_loc1_);
      }
      
      private function checkSave(param1:Event) : void
      {
         var _loc5_:MovieClip = null;
         var _loc6_:ShipInfo = null;
         var _loc7_:Boolean = false;
         var _loc2_:int = 0;
         var _loc3_:Number = TimeManager.getInstance().getTime() / 1000;
         var _loc4_:String = "save";
         while(_loc2_ < this.resList.numChildren)
         {
            _loc5_ = this.resList.getChildAt(_loc2_) as MovieClip;
            _loc2_++;
            if(_loc5_.visible)
            {
               _loc6_ = _loc5_["data"] as ShipInfo;
               _loc7_ = _loc3_ < _loc6_.protect_time;
               if(_loc7_ != _loc5_[_loc4_].visible)
               {
                  _loc5_[_loc4_].visible = _loc7_;
               }
            }
         }
      }
      
      private function onReturnRealTimer(param1:RealTimerEvent) : void
      {
         this.leaveTxt.text = StringUtil.substitute(Globalization.getString("expeditionWorld.142"),DateTime.getYYMMSSText(this.realTimerReturnResidue.residueTime));
      }
      
      private function onRealTimerReturnComplete(param1:RealTimerEvent) : void
      {
         this.leaveTxt.text = Globalization.getString("expeditionWorld.143");
         if(this.sp.visible)
         {
            this.callPage(this.areaPage.curPage);
         }
      }
      
      private function init() : void
      {
         this.realTimerReturnResidue = new RealTimer();
         this.realTimerReturnResidue.addEventListener(RealTimerEvent.RealTimer,this.onReturnRealTimer);
         this.realTimerReturnResidue.addEventListener(RealTimerEvent.Complete,this.onRealTimerReturnComplete);
         this.sceneView = new UISprite();
         addChild(this.sceneView);
         this.uiView = new UISprite();
         addChild(this.uiView);
         var _loc1_:int = 0;
         this.curConfInfo = this.confList[_loc1_];
         this.resList = this.curConfInfo.newResListMc();
         this.bgMc = this.curConfInfo.newBgMc();
         this.sceneView.addChild(this.bgMc);
         this.sceneView.addChild(this.resList);
         var _loc2_:int = 576;
         var _loc3_:int = 536;
         this.areaPage = new AreaPage();
         addChild(this.areaPage);
         this.titlePanel = new TitlePanel("btnRes");
         addChild(this.titlePanel);
         this.titlePanel.y = 30;
         this.sp = new UISprite();
         addChild(this.sp);
         this.spriteTxt = new Label(Globalization.getString("expeditionWorld.144"),TextFormatLib.white_12px_center,[FilterLib.glow_0x272727]);
         this.spriteTxt.x = 30;
         this.spriteTxt.y = 50;
         this.sp.addChild(this.spriteTxt);
         this.leaveTxt = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.leaveTxt.x = 10;
         this.leaveTxt.y = 70;
         this.sp.addChild(this.leaveTxt);
         this.curTxt = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.curTxt.x = 10;
         this.curTxt.y = 90;
         this.sp.addChild(this.curTxt);
         this.portPanel = new PortPanel();
         addChild(this.portPanel);
         this.stopAll();
         this.resetPos();
      }
      
      private function stopAll() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:PortShip = null;
         var _loc4_:AutoLoadBmp = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.resList.numChildren)
         {
            _loc2_ = this.resList.getChildAt(_loc1_) as MovieClip;
            _loc2_.buttonMode = true;
            if(!_loc2_["ship"])
            {
               _loc3_ = new PortShip();
               _loc2_["ship"] = _loc3_;
               _loc3_.x = 58;
               _loc3_.y = 101;
               _loc2_.addChildAt(_loc3_,0);
            }
            _loc2_["ship"].stop();
            _loc2_["flags"].gotoAndStop(1);
            if(!_loc2_["flags"]["gicon"])
            {
               _loc4_ = new AutoLoadBmp();
               _loc2_["flags"]["gicon"] = _loc4_;
               MovieClip(_loc2_["flags"]).addChild(_loc4_);
            }
            _loc2_["flags"].visible = false;
            _loc2_["campFlags"].visible = false;
            _loc2_["campFlags"].gotoAndStop(1);
            _loc2_["ownIcon"].visible = false;
            _loc2_["ownIcon"].stop();
            _loc2_["save"].visible = false;
            _loc2_.visible = false;
            _loc1_++;
         }
      }
      
      private function refresh(param1:Array) : void
      {
         var _loc3_:ShipInfo = null;
         var _loc4_:MovieClip = null;
         var _loc5_:PortShip = null;
         this.stopAll();
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            _loc4_ = this.resList.getChildByName("ship" + _loc3_.posInx) as MovieClip;
            _loc4_.visible = true;
            _loc5_ = _loc4_["ship"] as PortShip;
            _loc5_.loadShip(_loc3_.typeId);
            _loc5_.play();
            _loc4_["playerName"].text = _loc3_.playerName;
            _loc4_["playerName"].textColor = WordMapUtil.getAttackColor(_loc3_.atk_value);
            if(_loc3_.typeId == 4)
            {
               _loc4_["level"].text = "";
            }
            else
            {
               _loc4_["level"].text = "Lv." + _loc3_.level;
            }
            if(_loc3_.userId == MainData.getInstance().userData.uid)
            {
               _loc4_["ownIcon"].visible = true;
               _loc4_["ownIcon"].play();
            }
            _loc4_["data"] = _loc3_;
            if(_loc3_.guild_id)
            {
               AutoLoadBmp(_loc4_["flags"]["gicon"]).setUrl(UrlManager.getEmblemSmallUrl(_loc3_.guildTypeId));
               _loc4_["flags"].visible = true;
            }
            if(_loc3_.group_id)
            {
               _loc4_["campFlags"].visible = true;
               _loc4_["campFlags"].gotoAndStop(WordMapUtil.campFlagId(_loc3_.group_id));
            }
            _loc2_++;
         }
         this.checkSave(null);
         this.timer.start();
      }
      
      private function test() : void
      {
         var _loc3_:ShipInfo = null;
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < 14)
         {
            _loc3_ = new ShipInfo();
            _loc3_.playerName = "playerN" + _loc2_;
            _loc3_.level = 33;
            _loc3_.guildTypeId = 2;
            _loc3_.posInx = _loc2_ + 1;
            _loc3_.uid = _loc2_;
            _loc3_.typeId = 3;
            _loc1_.push(_loc3_);
            _loc2_++;
         }
         this.refresh(_loc1_);
      }
      
      public function show(param1:Object) : void
      {
         this.portPanel.visible = false;
         this.portPanel.isCheck = false;
         AppFacade.instance.registerMediator(this.m);
         portId = param1.portid;
         var _loc2_:Boolean = Boolean(param1.isme);
         this.initShow();
         this.areaPage.initPage(1,1);
         this.areaPage.titleName = XmlManager.seaPortConf[portId].@portName;
         if(portId == MainData.getInstance().userData.curSeaPort)
         {
            _loc2_ = true;
         }
         else
         {
            _loc2_ = false;
         }
         if(_loc2_)
         {
            this.callPageForMe();
         }
         else
         {
            this.callPage(this.areaPage.curPage);
         }
         this.checkGuide();
      }
      
      private function checkGuide() : void
      {
         GuideManager.getInstance().getRunningGuide(Step.PORT,this);
      }
      
      private function hideGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      public function callPageForMe() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_SHIPLISTFORME);
      }
      
      public function callPage(param1:int) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_SHIPLIST,[portId,param1]);
      }
      
      private function checkPortPanel(param1:int) : void
      {
         this.portPanel.checkShow(param1);
         this.resetPos();
      }
      
      public function refreshData(param1:Object) : void
      {
         var _loc6_:Object = null;
         var _loc7_:ShipInfo = null;
         var _loc8_:Number = NaN;
         var _loc2_:String = StringUtil.substitute(Globalization.getString("Gl.113"),XmlManager.seaPortConf[portId].@portName,this.areaPage.curPage);
         var _loc3_:InEffectPanel = InEffectPanel.show(_loc2_);
         _loc3_.x = Core.stgW - _loc3_.width >> 1;
         _loc3_.y = Core.stgH - _loc3_.height >> 1;
         addChild(_loc3_);
         this.areaPage.initPage(this.areaPage.curPage,param1.page_count);
         var _loc4_:Object = param1.data;
         var _loc5_:Array = [];
         for each(_loc6_ in _loc4_)
         {
            _loc7_ = new ShipInfo();
            _loc7_.posInx = _loc6_.place_id;
            _loc7_.userId = _loc6_.uid;
            _loc7_.playerName = _loc6_.uname;
            if(_loc7_.userId == MainData.getInstance().userData.uid)
            {
               _loc7_.playerName = NameTools.filterName(_loc7_.playerName);
            }
            _loc7_.level = _loc6_.level;
            _loc7_.group_id = _loc6_.group_id;
            _loc7_.guild_id = _loc6_.guild_id;
            _loc7_.protect_time = TimeManager.setTimezoneOffset(_loc6_.protect_cdtime * 1000).time / 1000 >> 0;
            _loc7_.atk_value = _loc6_.atk_value;
            _loc7_.typeId = _loc6_.boat_type;
            _loc7_.guildTypeId = _loc6_.guild_emblem;
            if(_loc6_.hasOwnProperty("ship_id"))
            {
               _loc7_.ship_id = _loc6_.ship_id;
            }
            _loc5_.push(_loc7_);
         }
         this.refresh(_loc5_);
         this.checkPortPanel(portId);
         if(param1.hasOwnProperty("occupied_page_id"))
         {
            this.sp.visible = true;
            if(param1.occupied_page_id == 0)
            {
               this.curTxt.htmlText = Globalization.getString("expeditionWorld.145");
               this.isHas = false;
            }
            else
            {
               this.curTxt.htmlText = Globalization.getString("expeditionWorld.146");
               this.isHas = true;
            }
            _loc8_ = TimeManager.getInstance().getTime();
            this.startReturn(param1.end_time * 1000 - _loc8_);
         }
         else
         {
            this.sp.visible = false;
         }
      }
      
      public function startReturn(param1:int) : void
      {
         this.realTimerReturnResidue.reset();
         this.realTimerReturnResidue.totalTime = param1;
         this.realTimerReturnResidue.start();
      }
      
      private function initShow() : void
      {
         this.bgMc = this.curConfInfo.newBgMc();
         this.sceneView.addChildAt(this.bgMc,0);
      }
      
      public function close() : void
      {
         this.hideGuide();
         this.timer.stop();
         this.clear();
         this.stopAll();
         this.realTimerReturnResidue.reset();
         AppFacade.instance.removeMediator(PortShipSceneMediator.NAME);
      }
      
      private function clear() : void
      {
         if(this.bgMc)
         {
            this.bgMc.parent.removeChild(this.bgMc);
            this.bgMc = null;
         }
      }
      
      override public function dispose() : void
      {
         this.hideGuide();
         this.timer.stop();
         this.clear();
         this.resList = null;
         AppFacade.instance.removeMediator(PortShipSceneMediator.NAME);
         super.dispose();
         this.m._view = null;
         this.m = null;
      }
   }
}

