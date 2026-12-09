package expeditionWord.view
{
   import com.greensock.TweenLite;
   import expeditionWord.mediator.ExpeditionWordSceneMediator;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.core.scene.GameScene;
   import game.events.BaseEvent;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.MouseManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.openModule;
   
   public class ExpeditionWordScene extends UISprite implements IModulePart
   {
      
      private var _expeditionWordMediator:ExpeditionWordSceneMediator;
      
      private var _container:UISprite;
      
      private var _bgC:UISprite;
      
      private var _bgBmp:Bitmap;
      
      private var _mapWidth:int;
      
      private var _mapHeight:int;
      
      private var _prvEffect:UISprite;
      
      private var _timerPane:UISprite;
      
      private var _btnReturn:ImgButton;
      
      private var _formatBtn:ImgButton;
      
      private var _bagBtn:ImgButton;
      
      private var _herotn:ImgButton;
      
      private var _helpBtn:ImgButton;
      
      public var sceneMiddle:ExpeditionWordMiddle;
      
      public var statePane:UISprite;
      
      public var gradeBg:UISkin;
      
      public var curGradeUI:UISkin;
      
      public var starNum:Label;
      
      public var jifenTxtUI:UISkin;
      
      public var jifenNum:Label;
      
      public var attackNum:Label;
      
      public var defendBuff:Label;
      
      public var hpBuff:Label;
      
      private var curGrade:int;
      
      private var CurStar:int;
      
      public var selectbg:UISkin;
      
      public var selectbg1:UISkin;
      
      public var selectbg2:UISkin;
      
      public var buffSprite:UISprite;
      
      public var passEffect:MovieClip;
      
      private var buffBg:UISkin;
      
      public var failtime:int;
      
      public var retrytime:int;
      
      public var rankList:ExpeditionWordRankList;
      
      public var leftBtn:ImgButton;
      
      public var rightBtn:ImgButton;
      
      private var sp:UISprite;
      
      private var attackInt:int;
      
      private var sp1:UISprite;
      
      private var defInt:int;
      
      private var sp2:UISprite;
      
      private var lifeInt:int;
      
      public function ExpeditionWordScene()
      {
         super();
         this.init();
         this._expeditionWordMediator = new ExpeditionWordSceneMediator(this);
         this.isLive = false;
      }
      
      private function init() : void
      {
         this._container = new UISprite();
         addChild(this._container);
         this._bgC = new UISprite();
         this._container.addChild(this._bgC);
         this.sceneMiddle = new ExpeditionWordMiddle();
         this.sceneMiddle.mouseEnabled = false;
         this._container.addChild(this.sceneMiddle);
         this.statePane = new UISprite();
         addChild(this.statePane);
         this.gradeBg = UIManager.getUISkin("BloodWarIcon6");
         this.gradeBg.setSize(264,39);
         this.statePane.addChild(this.gradeBg);
         this.curGradeUI = UIManager.getUISkin("expedotionCurGarde");
         this.curGradeUI.x = 15;
         this.curGradeUI.y = 2;
         this.statePane.addChild(this.curGradeUI);
         this.starNum = new Label("",TextFormatLib.format_0xFFB932_16px);
         this.starNum.x = 87;
         this.starNum.y = 10;
         this.statePane.addChild(this.starNum);
         this.jifenTxtUI = UIManager.getUISkin("expedotionCurGardeJifen");
         this.jifenTxtUI.x = 160;
         this.jifenTxtUI.y = 2;
         this.statePane.addChild(this.jifenTxtUI);
         this.jifenNum = new Label("",TextFormatLib.format_0xFFB932_16px);
         this.jifenNum.x = 227;
         this.jifenNum.y = 10;
         this.statePane.addChild(this.jifenNum);
         this.buffSprite = new UISprite();
         addChild(this.buffSprite);
         this.buffBg = UIManager.getUISkin("expeditionNatureBg");
         this.buffSprite.addChild(this.buffBg);
         var _loc1_:Label = new Label(Globalization.getString("expeditionWorld.30"),TextFormatLib.format_0xFFB932_12px_songti);
         _loc1_.x = 100;
         _loc1_.y = 17;
         this.buffSprite.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("line2");
         _loc2_.x = 35;
         _loc2_.y = 37;
         _loc2_.width = 225;
         this.buffSprite.addChild(_loc2_);
         this.sp = new UISprite();
         this.buffSprite.addChild(this.sp);
         var _loc3_:UISkin = UIManager.getUISkin("formation_bg");
         _loc3_.x = 40;
         _loc3_.y = 40;
         this.sp.addChild(_loc3_);
         this.selectbg = UIManager.getUISkin("selected_general");
         this.selectbg.setSize(60,60);
         this.selectbg.x = 35;
         this.selectbg.y = 35;
         this.selectbg.visible = false;
         this.sp.addChild(this.selectbg);
         var _loc4_:UISkin = UIManager.getUISkin("expeditionNatureAttack");
         _loc4_.x = 40;
         _loc4_.y = 40;
         this.sp.addChild(_loc4_);
         this.attackNum = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.attackNum.x = 40;
         this.attackNum.y = 70;
         this.attackNum.width = 50;
         this.attackNum.autoSize = "center";
         this.sp.addChild(this.attackNum);
         this.sp.addEventListener(MouseEvent.ROLL_OVER,this.attackUIHandler);
         this.sp.addEventListener(MouseEvent.ROLL_OUT,this.attackOutHandler);
         this.sp1 = new UISprite();
         this.buffSprite.addChild(this.sp1);
         this.selectbg1 = UIManager.getUISkin("selected_general");
         this.selectbg1.setSize(60,60);
         this.selectbg1.x = 117;
         this.selectbg1.y = 35;
         this.selectbg1.visible = false;
         this.sp1.addChild(this.selectbg1);
         var _loc5_:UISkin = UIManager.getUISkin("formation_bg");
         _loc5_.x = 122;
         _loc5_.y = 40;
         this.sp1.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("expeditionNatureDefen");
         _loc6_.x = 122;
         _loc6_.y = 40;
         this.sp1.addChild(_loc6_);
         this.defendBuff = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.defendBuff.x = 122;
         this.defendBuff.y = 70;
         this.defendBuff.width = 50;
         this.defendBuff.autoSize = "center";
         this.sp1.addChild(this.defendBuff);
         this.sp1.addEventListener(MouseEvent.ROLL_OVER,this.sp1OverHandler);
         this.sp1.addEventListener(MouseEvent.ROLL_OUT,this.sp1OutHandler);
         this.sp2 = new UISprite();
         this.buffSprite.addChild(this.sp2);
         this.selectbg2 = UIManager.getUISkin("selected_general");
         this.selectbg2.setSize(60,60);
         this.selectbg2.x = 197;
         this.selectbg2.y = 35;
         this.selectbg2.visible = false;
         this.sp2.addChild(this.selectbg2);
         var _loc7_:UISkin = UIManager.getUISkin("formation_bg");
         _loc7_.x = 202;
         _loc7_.y = 40;
         this.sp2.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("expeditionNatureLife");
         _loc8_.x = 202;
         _loc8_.y = 40;
         this.sp2.addChild(_loc8_);
         this.hpBuff = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.hpBuff.x = 202;
         this.hpBuff.y = 70;
         this.hpBuff.width = 50;
         this.hpBuff.autoSize = "center";
         this.sp2.addChild(this.hpBuff);
         this.sp2.addEventListener(MouseEvent.ROLL_OVER,this.sp2OverHandler);
         this.sp2.addEventListener(MouseEvent.ROLL_OUT,this.sp2OutHandler);
         this.leftBtn = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this.leftBtn.visible = false;
         addChild(this.leftBtn);
         this.leftBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this.rightBtn = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         addChild(this.rightBtn);
         this.rightBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this.rankList = new ExpeditionWordRankList();
         addChild(this.rankList);
         this._timerPane = new UISprite();
         addChild(this._timerPane);
         this._btnReturn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._btnReturn.x = 160;
         this._btnReturn.y = -35;
         this._timerPane.addChild(this._btnReturn);
         this._btnReturn.addEventListener(MouseEvent.CLICK,this.clickReturn);
         this._bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this._bagBtn.x = this._btnReturn.x - this._btnReturn.width - 3;
         this._bagBtn.y = -40;
         this._timerPane.addChild(this._bagBtn);
         this._bagBtn.addEventListener(MouseEvent.CLICK,this.bagHandler);
         this._formatBtn = new ImgButton(UIManager.getMultiUISkin("btn_Format"));
         this._formatBtn.x = this._bagBtn.x - this._bagBtn.width - 21;
         this._formatBtn.y = -36;
         this._timerPane.addChild(this._formatBtn);
         this._formatBtn.addEventListener(MouseEvent.CLICK,this.formatHandler);
         this._herotn = new ImgButton(UIManager.getMultiUISkin("partner"));
         this._herotn.x = this._formatBtn.x - this._formatBtn.width - 13;
         this._herotn.y = -35;
         this._timerPane.addChild(this._herotn);
         this._herotn.addEventListener(MouseEvent.CLICK,this.heroHandler);
         this._helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this._helpBtn.x = this._herotn.x - this._herotn.width - 23;
         this._helpBtn.y = -35;
         this._timerPane.addChild(this._helpBtn);
         this._helpBtn.addEventListener(MouseEvent.CLICK,this._helpBtnHandler);
         this.passEffect = AssetManager.getMc("expeditionWorldOver");
         this.passEffect.x = 664;
         this.passEffect.y = 196;
         this.passEffect.stop();
         this.passEffect.visible = false;
         addChild(this.passEffect);
         this._prvEffect = new UISprite();
         this._prvEffect.mouseChildren = false;
         this._prvEffect.mouseEnabled = false;
         this._container.addChild(this._prvEffect);
         this._bgBmp = new Bitmap();
         this._bgC.addChild(this._bgBmp);
         this._bgC.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.stageResize();
         this.sceneMiddle.addEventListener(ExpeditionWordMiddle.NAME,this.sceneMiddleHandler);
      }
      
      private function _helpBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ExpeditionWordHelpWin = new ExpeditionWordHelpWin();
         PopUpCenter.addPopUp(ExpeditionWordHelpWin.NAME,_loc2_,true,true);
      }
      
      private function sp2OutHandler(param1:MouseEvent) : void
      {
         this.selectbg2.visible = false;
      }
      
      private function sp2OverHandler(param1:MouseEvent) : void
      {
         this.selectbg2.visible = true;
      }
      
      private function sp1OutHandler(param1:MouseEvent) : void
      {
         this.selectbg1.visible = false;
      }
      
      private function sp1OverHandler(param1:MouseEvent) : void
      {
         this.selectbg1.visible = true;
      }
      
      private function attackOutHandler(param1:MouseEvent) : void
      {
         this.selectbg.visible = false;
      }
      
      private function attackUIHandler(param1:MouseEvent) : void
      {
         this.selectbg.visible = true;
      }
      
      private function sceneMiddleHandler(param1:BaseEvent) : void
      {
         var _loc2_:Point = this.sceneMiddle.getPoint(param1.data.name);
      }
      
      private function onClickFlexBtn(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         switch(_loc2_)
         {
            case this.leftBtn:
               TweenLite.to(this.rankList,0.2,{"x":Core.stgW - this.rankList.width});
               this.leftBtn.visible = false;
               this.rightBtn.visible = true;
               break;
            case this.rightBtn:
               TweenLite.to(this.rankList,0.2,{"x":Core.stgW + 250});
               this.leftBtn.visible = true;
               this.rightBtn.visible = false;
         }
      }
      
      private function formatHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.EXPEDITIONWORDWINDOW,true,2);
      }
      
      private function bagHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_backPack);
      }
      
      private function heroHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      private function mouseDown(param1:Event) : void
      {
         this._container.startDrag(false,new Rectangle(Core.stgW - this._mapWidth,Core.stgH - this._mapHeight,this._mapWidth - Core.stgW,this._mapHeight - Core.stgH));
         Core.stg.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
         MouseManager.ins.setState(MouseManager.state_drag);
      }
      
      private function clickReturn(param1:Event) : void
      {
         GameScene.closeScene(GameScene.EXPEDITIONWORD);
         var _loc2_:* = GlobalDataManager.instance.heroInfo;
         AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
      }
      
      private function setBgMap() : void
      {
         if(this._bgBmp.bitmapData)
         {
            this._bgBmp.bitmapData.dispose();
            this._bgBmp.bitmapData = null;
         }
         this.stopDragMap();
         this._bgBmp.bitmapData = AssetManager.getImgData("world.worldmapbg2");
         this._mapHeight = this._bgBmp.height;
         this._mapWidth = this._bgBmp.width;
         this.clearEffect();
         this._prvEffect.addChild(AssetManager.getMc("world.worldmappv2"));
      }
      
      public function stageResize() : void
      {
         this.statePane.x = Core.stgW - 770;
         this.statePane.y = 20;
         this.buffSprite.x = Core.stgW - 778;
         this.buffSprite.y = Core.stgH - 101;
         this._timerPane.x = Core.stgW - 230;
         this._timerPane.y = Core.stgH - 40;
         this.rankList.x = Core.stgW - 207;
         this.rankList.y = Core.stgH - 500;
         this.leftBtn.x = Core.stgW - 20;
         this.leftBtn.y = Core.stgH - 519;
         this.rightBtn.x = Core.stgW - 20;
         this.rightBtn.y = Core.stgH - 519;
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
      
      public function show(param1:Object) : void
      {
         AppFacade.instance.registerMediator(this._expeditionWordMediator);
         AppFacade.instance.sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         this.setBgMap();
         this.sceneMiddle.initHeaderMc();
         this.sceneMiddle.initListMc(param1.passnum,param1.buyboxnum);
         var _loc2_:Point = this.sceneMiddle.getPoint(param1.passnum);
         this.resetPos(_loc2_);
         this.rankList.showView(param1.rank);
         this.starNum.text = String(param1.stars);
         this.jifenNum.text = String(param1.point);
         this.failtime = param1.failtime;
         this.retrytime = param1.retrytime;
         this.curGrade = param1.point;
         this.CurStar = param1.stars;
         this.attackInt = param1.buffInfo.attackBuff;
         this.defInt = param1.buffInfo.defendBuff;
         this.lifeInt = param1.buffInfo.hpBuff;
         this.attackNum.text = StringUtil.substitute("+ {0}%",param1.buffInfo.attackBuff);
         this.defendBuff.text = StringUtil.substitute("+ {0}%",param1.buffInfo.defendBuff);
         this.hpBuff.text = StringUtil.substitute("+ {0}%",param1.buffInfo.hpBuff);
         this.sp.setToolTip(StringUtil.substitute(Globalization.getString("expeditionWorld.31"),this.attackInt));
         this.sp1.setToolTip(StringUtil.substitute(Globalization.getString("expeditionWorld.32"),this.defInt));
         this.sp2.setToolTip(StringUtil.substitute(Globalization.getString("expeditionWorld.33"),this.lifeInt));
         if(param1.passnum == 29 && param1.buyboxnum > 0)
         {
            this.passEffect.visible = true;
            this.passEffect.play();
         }
         else
         {
            this.passEffect.visible = false;
            this.passEffect.stop();
         }
      }
      
      public function setViewData(param1:Object) : void
      {
         this.starNum.text = String(param1.stars);
         this.jifenNum.text = String(param1.point);
         var _loc2_:int = param1.point - this.curGrade;
         var _loc3_:int = param1.stars - this.CurStar;
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("expeditionWorld.115"),_loc3_,_loc2_),
            "textFormat":TextFormatLib.format_0x00FF00_16px
         });
         this.curGrade = param1.point;
         this.CurStar = param1.stars;
         this.sceneMiddle.initListMc(param1.passnum,param1.buyboxnum);
      }
      
      public function updateBuff(param1:Object) : void
      {
         this.starNum.text = String(param1.stars);
         this.CurStar = param1.stars;
         this.attackInt = param1.buffInfo.attackBuff;
         this.defInt = param1.buffInfo.defendBuff;
         this.lifeInt = param1.buffInfo.hpBuff;
         this.attackNum.text = StringUtil.substitute("+ {0}%",param1.buffInfo.attackBuff);
         this.defendBuff.text = StringUtil.substitute("+ {0}%",param1.buffInfo.defendBuff);
         this.hpBuff.text = StringUtil.substitute("+ {0}%",param1.buffInfo.hpBuff);
         this.sp.setToolTip(StringUtil.substitute(Globalization.getString("expeditionWorld.31"),this.attackInt));
         this.sp1.setToolTip(StringUtil.substitute(Globalization.getString("expeditionWorld.32"),this.defInt));
         this.sp2.setToolTip(StringUtil.substitute(Globalization.getString("expeditionWorld.33"),this.lifeInt));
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
      
      override public function dispose() : void
      {
         this.clear();
         AppFacade.instance.removeMediator(ExpeditionWordSceneMediator.NAME);
         super.dispose();
         this._expeditionWordMediator = null;
      }
      
      private function clear() : void
      {
         if(this._bgBmp.bitmapData)
         {
            this._bgBmp.bitmapData.dispose();
            this._bgBmp.bitmapData = null;
         }
         this.passEffect.stop();
         this.passEffect.parent && this.passEffect.parent.removeChild(this.passEffect);
         this.passEffect = null;
         this.stopDragMap();
         this.sceneMiddle.clearMovie();
      }
      
      public function close() : void
      {
      }
   }
}

