package game.modules.newworldmine.mvc.view.components
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.manager.AssetManager;
   import game.modules.newworldmine.mvc.controller.DataCommonReadyCommand;
   import game.modules.newworldmine.mvc.controller.StartupCommand;
   import game.modules.newworldmine.mvc.model.DataProxy;
   import game.modules.newworldmine.mvc.model.ServiceProxy;
   import game.modules.newworldmine.mvc.model.vo.MineVO;
   import game.modules.newworldmine.mvc.view.NewWorldMineMediator;
   import game.modules.newworldmine.mvc.view.utils.Texture;
   import game.modules.world.view.com.AreaPage;
   import game.modules.world.view.com.InEffectPanel;
   import game.modules.world.view.com.TitlePanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.toolTip.ToolTip;
   import mmo.utils.AutoLoadBmp;
   import util.ViewUtilities;
   
   public class NewWorldMineComp extends ModulePart
   {
      
      public static const BTN_GIVE_UP:String = "btnNewWorldMineGiveUp";
      
      public static const BTN_OCCUPATION:String = "btnNewWorldMineOccupation";
      
      public static const BTN_PLUNDER:String = "btnNewWorldMinePlunder";
      
      public static const BTN_INFO_CLOSE:String = "btnNewWorldMineInfoClose";
      
      public static const BTN_SPREAD:String = "btnNewWorldMineSpread";
      
      public static const BTN_FURL:String = "btnNewWorldMineFurl";
      
      public static const BTN_NPC_ATTACK_NOW:String = "btnNewWorldMineNpcAttackNow";
      
      public static const EVENT_VIEW_USER_INFO:String = "eventNewWorldMineViewUserInfo";
      
      public static const EVENT_VIEW_GUILD:String = "eventNewWorldMineViewGuild";
      
      private var _facade:AppFacade;
      
      private var _mineTip:ToolTip;
      
      private var _mineList:MovieClip;
      
      private var _bgAndMines:UISprite;
      
      private var _topBTNS:TitlePanel;
      
      private var _myMine:MyMineComp;
      
      private var _mineInfo:MineInfoComp;
      
      private var _areaPage:AreaPage;
      
      private var _report:ReportComp;
      
      public function NewWorldMineComp()
      {
         super();
         isLive = false;
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.NEW_WORLD_MINE_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.NEW_WORLD_MINE_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.NEW_WORLD_MINE_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         this._bgAndMines = addChild(new UISprite()) as UISprite;
         this._bgAndMines.addChild(AssetManager.getMc(Texture.BG)) as MovieClip;
         this._mineList = this._bgAndMines.addChild(AssetManager.getMc(Texture.MINE_LIST)) as MovieClip;
         this._topBTNS = addChild(new TitlePanel(Texture.BTN_PORT_MINE)) as TitlePanel;
         this._topBTNS.y = 30;
         this._myMine = addChild(new MyMineComp()) as MyMineComp;
         this._myMine.y = 130;
         this._report = addChild(new ReportComp()) as ReportComp;
         this._report.y = 346;
         this._areaPage = addChild(new AreaPage()) as AreaPage;
         this._mineInfo = new MineInfoComp();
         this.layout();
         this._initMVC();
      }
      
      public function layout() : void
      {
         this._bgAndMines.x = this._bgAndMines.y = 0;
         this._topBTNS.x = Core.stgW - this._topBTNS.width - 10;
         this._myMine.x = Core.stgW - this._myMine.width;
         this._report.x = Core.stgW - this._report.width;
         this._areaPage.x = (Core.stgW - this._areaPage.width >> 1) - 40;
         this._areaPage.y = Core.stgH - 121;
      }
      
      public function drag(param1:Boolean = true) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1)
         {
            _loc2_ = Core.baseStgW - Core.stgW;
            _loc3_ = Core.baseStgH - Core.stgH;
            if(_loc2_ != 0 && _loc3_ != 0)
            {
               this._bgAndMines.startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
            }
         }
         else
         {
            this._bgAndMines.stopDrag();
         }
      }
      
      public function hideMine(param1:int = -1) : void
      {
         var _loc2_:* = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc6_:AutoLoadBmp = null;
         _loc2_ = int(this._mineList.numChildren - 1);
         while(_loc2_ > param1)
         {
            _loc3_ = this._mineList.getChildAt(_loc2_) as MovieClip;
            ViewUtilities.convertButtonMode(_loc3_);
            _loc3_.visible = false;
            _loc3_.gotoAndStop(1);
            _loc4_ = _loc3_.getChildAt(1) as MovieClip;
            _loc4_.gotoAndStop(1);
            _loc5_ = _loc3_.getChildAt(3) as MovieClip;
            _loc5_.gotoAndStop(1);
            if(_loc3_.numChildren == 4)
            {
               _loc6_ = _loc3_.addChild(new AutoLoadBmp()) as AutoLoadBmp;
               _loc6_.x = -14;
               _loc6_.y = 54;
            }
            _loc2_--;
         }
      }
      
      public function setMinesList(param1:Vector.<MineVO>) : void
      {
         var _loc2_:* = int(param1.length - 1);
         _loc2_ = int(param1.length - 1);
         while(_loc2_ > -1)
         {
            this.setMine(_loc2_,param1[_loc2_]);
            _loc2_--;
         }
      }
      
      public function setMine(param1:int, param2:MineVO) : void
      {
         var _loc3_:AutoLoadBmp = null;
         var _loc4_:MovieClip = this._mineList.getChildAt(param1) as MovieClip;
         _loc4_.visible = true;
         _loc4_.gotoAndStop(param2.icon);
         var _loc5_:MovieClip = _loc4_.getChildAt(1) as MovieClip;
         if(param2.occupantIsSelf)
         {
            _loc5_.visible = true;
            _loc5_.gotoAndPlay(1);
         }
         else
         {
            _loc5_.visible = false;
            _loc5_.gotoAndStop(1);
         }
         var _loc6_:TextField = _loc4_.getChildAt(2) as TextField;
         _loc6_.text = param2.occupantInfo;
         var _loc7_:MovieClip = _loc4_.getChildAt(3) as MovieClip;
         if(param2.occupantFlag)
         {
            _loc7_.gotoAndStop(param2.occupantFlag);
            _loc7_.visible = true;
         }
         else
         {
            _loc7_.gotoAndStop(1);
            _loc7_.visible = false;
         }
         _loc3_ = _loc4_.getChildAt(4) as AutoLoadBmp;
         if(param2.occupantGuildIcon)
         {
            _loc3_.setUrl(param2.occupantGuildIcon);
            _loc3_.visible = true;
         }
         else
         {
            _loc3_.visible = false;
         }
      }
      
      public function setMineInfo(param1:MineVO) : void
      {
         this._mineInfo.setInfo(param1);
         PopUpCenter.addPopUp(MineInfoComp.NAME,this._mineInfo,true,true);
      }
      
      public function setAreaPage(param1:String, param2:int = 0, param3:int = 0) : void
      {
         if(Boolean(param2) && Boolean(param3))
         {
            this._areaPage.initPage(param2,param3);
         }
         this._areaPage.titleName = param1;
         var _loc4_:InEffectPanel = addChild(InEffectPanel.show(param1)) as InEffectPanel;
         _loc4_.x = Core.stgW - _loc4_.width >> 1;
         _loc4_.y = Core.stgH - _loc4_.height >> 1;
      }
      
      public function setMineTip(param1:String = null, param2:Point = null) : void
      {
         var _loc3_:Point = null;
         if(this._mineTip == null)
         {
            this._mineTip = addChild(new ToolTip("")) as ToolTip;
         }
         if(param1)
         {
            this._mineTip.setText(param1);
            _loc3_ = this.getToolTipPosition(new Point(param2.x,param2.y));
            this._mineTip.x = _loc3_.x;
            this._mineTip.y = _loc3_.y;
            this._mineTip.visible = true;
         }
         else
         {
            this._mineTip.visible = false;
         }
      }
      
      private function getToolTipPosition(param1:Point) : Point
      {
         param1.x > Core.stgW - this._mineTip.width - 3 && (param1.x = Core.stgW - this._mineTip.width - 3);
         param1.x < 0 && (param1.x = 0);
         param1.y > Core.stgH - this._mineTip.height && (param1.y = param1.y - (this.height + this._mineTip.height));
         return param1;
      }
      
      public function playOnce(param1:String, param2:Number = 0) : void
      {
         var duration:Number;
         var mc:MovieClip = null;
         var textureName:String = param1;
         var offsetY:Number = param2;
         mc = addChild(AssetManager.getMc(textureName)) as MovieClip;
         mc.x = Core.stgW >> 1;
         mc.y = (Core.stgH >> 1) + offsetY;
         mc.gotoAndStop(1);
         duration = mc.totalFrames / Core.stg.frameRate;
         TweenLite.to(mc,duration,{
            "frame":mc.totalFrames,
            "onComplete":function():void
            {
               removeChild(mc);
            }
         });
      }
      
      override public function show(param1:Object) : void
      {
         this._setup();
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.NEW_WORLD_MINE_STARTUP,NoticeConst.NEW_WORLD_MINE_DATA_COMMON_READY);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(NewWorldMineMediator.NAME);
         if(this._mineTip)
         {
            if(this._mineTip.parent)
            {
               this._mineTip.parent.removeChild(this._mineTip);
            }
            this._mineTip = null;
         }
         this._myMine.dispose();
         this._myMine = null;
         if(this._mineInfo)
         {
            if(this._mineInfo.isShow)
            {
               this._mineInfo.close();
            }
            this._mineInfo.dispose();
            this._mineInfo = null;
         }
         this.dispose();
      }
      
      public function get bgAndMines() : UISprite
      {
         return this._bgAndMines;
      }
      
      public function get topBTNS() : TitlePanel
      {
         return this._topBTNS;
      }
      
      public function get mineList() : MovieClip
      {
         return this._mineList;
      }
      
      public function get myMine() : MyMineComp
      {
         return this._myMine;
      }
      
      public function get areaPage() : AreaPage
      {
         return this._areaPage;
      }
      
      public function get mineInfo() : MineInfoComp
      {
         return this._mineInfo;
      }
      
      public function get report() : ReportComp
      {
         return this._report;
      }
      
      public function get mineTip() : ToolTip
      {
         return this._mineTip;
      }
   }
}

