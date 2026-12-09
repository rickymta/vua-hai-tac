package gemExplore.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import gemExplore.view.ExploreIntroWindow;
   import gemExplore.view.ui.component.ExploreScene;
   import gemExplore.view.ui.component.GemReward;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ExploreGemMainUI extends UISprite
   {
      
      public static const GEM_NUM_MAX:int = 30;
      
      public static const SCENE_MAX:int = 5;
      
      private var _topspeedBG:UISkin;
      
      public var experienceIconContainer:UISprite;
      
      private var experienceIcon:UISkin;
      
      public var experienceEffectIcon:UISkin;
      
      public var exLabel:Label;
      
      public var topSpeedBtnContainer:UISprite;
      
      public var topSpeedBtn:Button;
      
      private var _integralLayer:Sprite;
      
      public var gemIntegral:Label;
      
      public var gemCream:Label;
      
      private var _topBtnContainer:Sprite;
      
      private var _backBtn:ImgButton;
      
      private var _bagBtn:ImgButton;
      
      private var _exchangeBtn:ImgButton;
      
      private var _composetBtn:ImgButton;
      
      private var _integralBtn:ImgButton;
      
      private var _smithBtn:ImgButton;
      
      private var _gemContainer:Sprite;
      
      public var autoExploreImg:UISkin;
      
      private var _gemSlotContainer:Sprite;
      
      private var _bottomContainer:Sprite;
      
      private var _midBtnContainer:Sprite;
      
      private var _exploreIntroBtn:ImgButton;
      
      public var autoExploreBtn:ImgButton;
      
      public var onceGetBtn:ImgButton;
      
      public var onceSaleBtn:ImgButton;
      
      private var _sceneContainer:Sprite;
      
      public var freeLabel:Label;
      
      public var goldExploreBtn:Button;
      
      public var wormTips:Label;
      
      public var descTitle:Label;
      
      public var descContent:Label;
      
      public var itemsSlotArr:Array = [];
      
      public var exploreSceneArr:Array = [];
      
      public function ExploreGemMainUI()
      {
         var _loc9_:GemReward = null;
         var _loc10_:ExploreScene = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("gemExploreBg");
         this.addChild(_loc1_);
         this._topspeedBG = UIManager.getUISkin("text_bg_13");
         this._topspeedBG.setSize(600,40);
         this._topspeedBG.x = 210;
         this._topspeedBG.y = 40;
         this.addChild(this._topspeedBG);
         this.experienceIconContainer = new UISprite();
         this.addChild(this.experienceIconContainer);
         this.experienceIcon = UIManager.getUISkin("BExperienceIcon");
         this.experienceIconContainer.addChild(this.experienceIcon);
         this.experienceIconContainer.setToolTip(Globalization.getString("explore.77"));
         this.experienceIconContainer.x = this._topspeedBG.x - 10;
         this.experienceIconContainer.y = this._topspeedBG.y + (this._topspeedBG.height - this.experienceIcon.height) * 0.5 - 2;
         this.experienceEffectIcon = UIManager.getUISkin("BExperienceEffectIcon");
         this.experienceEffectIcon.x = this.experienceIconContainer.x - 20;
         this.experienceEffectIcon.y = this.experienceIconContainer.y - 15;
         this.addChild(this.experienceEffectIcon);
         this.experienceEffectIcon.visible = false;
         this.exLabel = new Label("100000000",TextFormatLib.yellow_14px);
         this.exLabel.x = this.experienceIconContainer.x + this.experienceIconContainer.width;
         this.exLabel.y = 50;
         this.addChild(this.exLabel);
         this.topSpeedBtnContainer = new UISprite();
         this.topSpeedBtnContainer.x = this.experienceIconContainer.x + this.experienceIconContainer.width + 100;
         this.topSpeedBtnContainer.y = 50;
         this.addChild(this.topSpeedBtnContainer);
         this.topSpeedBtn = new Button(Globalization.getString("explore.50"),null,76,UIManager.getMultiUISkin("btn_topMenu"));
         this.topSpeedBtn.setTextOffset(0,-2);
         this.topSpeedBtn.enabled = false;
         this.topSpeedBtnContainer.addChild(this.topSpeedBtn);
         this._integralLayer = new Sprite();
         this._integralLayer.x = this.topSpeedBtnContainer.x + this.topSpeedBtnContainer.width + 20;
         this._integralLayer.y = 50;
         this.addChild(this._integralLayer);
         this._integralLayer.visible = false;
         var _loc2_:Label = new Label(Globalization.getString("explore.115"),TextFormatLib.format_verdana_0xffed89_14px);
         this._integralLayer.addChild(_loc2_);
         this.gemIntegral = new Label("",TextFormatLib.yellow_14px);
         this.gemIntegral.x = _loc2_.width;
         this._integralLayer.addChild(this.gemIntegral);
         var _loc3_:Label = new Label(Globalization.getString("explore.126"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc3_.x = this.gemIntegral.x + 80;
         this._integralLayer.addChild(_loc3_);
         this.gemCream = new Label("",TextFormatLib.yellow_14px);
         this.gemCream.x = _loc3_.x + _loc3_.width;
         this._integralLayer.addChild(this.gemCream);
         this._topBtnContainer = new Sprite();
         this._topBtnContainer.y = 2;
         this.addChild(this._topBtnContainer);
         this._topBtnContainer.addEventListener(MouseEvent.CLICK,this.topBtnClickHandler);
         this._smithBtn = new ImgButton(UIManager.getMultiUISkin("gemSmithBtn"));
         this._smithBtn.y = -3;
         this._topBtnContainer.addChild(this._smithBtn);
         this._smithBtn.visible = false;
         this._integralBtn = new ImgButton(UIManager.getMultiUISkin("gemMazeBtn"));
         this._integralBtn.x = this._smithBtn.width + 12;
         this._topBtnContainer.addChild(this._integralBtn);
         this._integralBtn.visible = false;
         this._composetBtn = new ImgButton(UIManager.getMultiUISkin("composeGemBtn"));
         this._composetBtn.x = this._integralBtn.x + this._integralBtn.width + 12;
         this._composetBtn.y = -3;
         this._topBtnContainer.addChild(this._composetBtn);
         this._composetBtn.visible = false;
         this._exchangeBtn = new ImgButton(UIManager.getMultiUISkin("exchangeGemBtn"));
         this._exchangeBtn.x = this._composetBtn.x + this._composetBtn.width + 12;
         this._topBtnContainer.addChild(this._exchangeBtn);
         this._bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this._bagBtn.x = this._exchangeBtn.x + this._exchangeBtn.width + 12;
         this._bagBtn.y = -4;
         this._topBtnContainer.addChild(this._bagBtn);
         this._backBtn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._backBtn.x = this._bagBtn.x + this._bagBtn.width + 12;
         this._topBtnContainer.addChild(this._backBtn);
         this._topBtnContainer.x = Core.stgW - this._topBtnContainer.width;
         this._gemContainer = new Sprite();
         this._gemContainer.y = 56;
         this.addChild(this._gemContainer);
         var _loc4_:UISkin = UIManager.getUISkin("exploreGemBg");
         _loc4_.y = 24;
         this._gemContainer.addChild(_loc4_);
         this._gemContainer.x = Core.stgW - _loc4_.width >> 1;
         this.autoExploreImg = UIManager.getUISkin("autoExploreing");
         this.autoExploreImg.x = _loc4_.width - this.autoExploreImg.width >> 1;
         this._gemContainer.addChild(this.autoExploreImg);
         this.autoExploreImg.visible = false;
         this._gemSlotContainer = new Sprite();
         this._gemSlotContainer.y = _loc4_.y + 16;
         this._gemContainer.addChild(this._gemSlotContainer);
         var _loc5_:int = 0;
         while(_loc5_ < GEM_NUM_MAX)
         {
            _loc9_ = new GemReward();
            _loc9_.x = _loc5_ % 10 * 86;
            _loc9_.y = int(_loc5_ / 10) * 92;
            _loc9_.id = _loc5_;
            this._gemSlotContainer.addChild(_loc9_);
            _loc9_.visible = false;
            this.itemsSlotArr.push(_loc9_);
            _loc5_++;
         }
         this._gemSlotContainer.x = (_loc4_.width - this._gemSlotContainer.width >> 1) + 60;
         this._bottomContainer = new Sprite();
         this.addChild(this._bottomContainer);
         this._midBtnContainer = new Sprite();
         this._midBtnContainer.x = 64;
         this._bottomContainer.addChild(this._midBtnContainer);
         this._exploreIntroBtn = new ImgButton(UIManager.getMultiUISkin("introGemBtn"));
         this._midBtnContainer.addChild(this._exploreIntroBtn);
         this._exploreIntroBtn.addEventListener(MouseEvent.CLICK,this.topBtnClickHandler);
         this.autoExploreBtn = new ImgButton(UIManager.getMultiUISkin("autoExploreBtn"));
         this.autoExploreBtn.x = this._exploreIntroBtn.width + 50;
         this._midBtnContainer.addChild(this.autoExploreBtn);
         this.onceGetBtn = new ImgButton(UIManager.getMultiUISkin("onceGetBtn"));
         this.onceGetBtn.x = this.autoExploreBtn.x + this.autoExploreBtn.width + 50;
         this._midBtnContainer.addChild(this.onceGetBtn);
         this.onceSaleBtn = new ImgButton(UIManager.getMultiUISkin("onceSaleBtn"));
         this.onceSaleBtn.x = this.onceGetBtn.x + this.onceGetBtn.width + 50;
         this._midBtnContainer.addChild(this.onceSaleBtn);
         this._sceneContainer = new Sprite();
         this._sceneContainer.y = this._midBtnContainer.height + 10;
         this._bottomContainer.addChild(this._sceneContainer);
         var _loc6_:UISkin = UIManager.getUISkin("exploreSceneBg");
         this._sceneContainer.addChild(_loc6_);
         this.freeLabel = new Label("",TextFormatLib.format_0xffed89_12px);
         this.freeLabel.x = 24;
         this.freeLabel.y = 12;
         this._sceneContainer.addChild(this.freeLabel);
         var _loc7_:Sprite = new Sprite();
         _loc7_.x = 100;
         _loc7_.y = 60;
         this._sceneContainer.addChild(_loc7_);
         var _loc8_:int = 0;
         while(_loc8_ < SCENE_MAX)
         {
            _loc10_ = new ExploreScene();
            _loc10_.x = _loc8_ * 138;
            _loc7_.addChild(_loc10_);
            _loc10_.id = _loc8_;
            this.exploreSceneArr.push(_loc10_);
            if(_loc8_ == SCENE_MAX - 1)
            {
               _loc10_.arrow.parent && _loc10_.arrow.parent.removeChild(_loc10_.arrow);
            }
            _loc8_++;
         }
         this.goldExploreBtn = new Button(Globalization.jinbitansuo,null,76,UIManager.getMultiUISkin("button_big"));
         this.goldExploreBtn.y = 27;
         this.goldExploreBtn.visible = false;
         this._sceneContainer.addChild(this.goldExploreBtn);
         this.wormTips = new Label(Globalization.baoshilanmantishi,TextFormatLib.format_0xff0000_12px,null,true,false);
         this.wormTips.x = _loc7_.x + 210;
         this.wormTips.y = _loc7_.y + _loc7_.height + 6;
         this.wormTips.visible = false;
         this._sceneContainer.addChild(this.wormTips);
         this.descTitle = new Label(Globalization.tansuoshuoming,TextFormatLib.format_0xffed89_12px,null,true,false);
         this.descTitle.x = _loc7_.x + 50;
         this.descTitle.y = this.wormTips.y + this.wormTips.height;
         this._sceneContainer.addChild(this.descTitle);
         this.descContent = new Label(Globalization.tansuoshuomingxiangxi,TextFormatLib.format_0xffed89_12px,null,true,false);
         this.descContent.x = this.descTitle.x + 12;
         this.descContent.y = this.descTitle.y + this.descTitle.height;
         this._sceneContainer.addChild(this.descContent);
         this._bottomContainer.x = (Core.stgW - this._bottomContainer.width >> 1) + 60;
         this._bottomContainer.y = Core.stgH - this._bottomContainer.height - 24;
         this.setChildIndex(this.experienceIconContainer,this.numChildren - 1);
         this.setChildIndex(this.experienceEffectIcon,this.numChildren - 1);
      }
      
      private function topBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:ModuleParams = null;
         var _loc4_:ExploreIntroWindow = null;
         switch(param1.target)
         {
            case this._backBtn:
               GameScene.closeScene(GameScene.MODULE_EXPLORE);
               break;
            case this._bagBtn:
               _loc3_ = new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open);
               _loc3_.isCenter = true;
               if(PopUpCenter.containsWin(ModuleName.module_backPack))
               {
                  _loc3_.action = ModuleParams.act_Close;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
               break;
            case this._exchangeBtn:
               _loc2_ = new ModuleParams(ModuleName.MODULE_GEM_EXCHANGE,ModuleParams.act_Open);
               _loc2_.isCenter = false;
               _loc2_.isModel = true;
               _loc2_.data = 6;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,false));
               break;
            case this._composetBtn:
               _loc2_ = new ModuleParams(ModuleName.MODULE_GEMINLAY,ModuleParams.act_Open);
               _loc2_.data = true;
               _loc2_.isModel = true;
               _loc2_.isCenter = true;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case this._integralBtn:
               _loc2_ = new ModuleParams(ModuleName.MODULE_GEM_INTEGRAL,ModuleParams.act_Open);
               _loc2_.data = true;
               _loc2_.isModel = true;
               _loc2_.isCenter = true;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case this._smithBtn:
               _loc2_ = new ModuleParams(ModuleName.MODULE_GEM_SMITH,ModuleParams.act_Open);
               _loc2_.data = true;
               _loc2_.isModel = true;
               _loc2_.isCenter = true;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case this._exploreIntroBtn:
               if(PopUpCenter.containsWin(ExploreIntroWindow.NAME))
               {
                  PopUpCenter.removePopUp(ExploreIntroWindow.NAME);
               }
               else
               {
                  _loc4_ = new ExploreIntroWindow();
                  PopUpCenter.addPopUp(ExploreIntroWindow.NAME,_loc4_,true,true);
               }
         }
      }
      
      public function setBtnStatus(param1:ImgButton, param2:Boolean) : void
      {
         if(param2)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param1);
            param1.filters = [];
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param1,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            param1.filters = [FilterLib.enbaleFilter];
         }
      }
      
      public function setComposeBtn(param1:Boolean) : void
      {
         this._composetBtn.visible = param1;
      }
      
      public function setIntegralBtn(param1:Boolean) : void
      {
         this._integralBtn.visible = param1;
         this._smithBtn.visible = param1;
         this._integralLayer.visible = param1;
      }
      
      public function stageResize() : void
      {
         this._topBtnContainer.x = Core.stgW - this._topBtnContainer.width;
         this._gemContainer.x = Core.stgW - this._gemContainer.width >> 1;
         this._gemSlotContainer.x = (this._gemContainer.width - this._gemSlotContainer.width >> 1) + 60;
         this._bottomContainer.x = (Core.stgW - this._bottomContainer.width >> 1) + 60;
         this._bottomContainer.y = Core.stgH - this._bottomContainer.height - 24;
      }
   }
}

