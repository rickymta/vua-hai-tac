package choiceness.mvc.view
{
   import choiceness.mvc.mediator.ServiceChallengeMediator;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ServiceChallengeScene extends ModulePart
   {
      
      public var challengeBattle:ServiceChallengeBattleInfo;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var btn_back:Button;
      
      private var numContainer:UISprite;
      
      public var btn_rule:Button;
      
      public var btn_support:DisplayObject;
      
      public var btn_score:DisplayObject;
      
      private var titleBg:UISkin;
      
      public var btn_updateFightInfo:Button;
      
      public var txt_updateCD:Label;
      
      public var btn_clearCD:ImgButton;
      
      public var box:UIBox;
      
      private var BGIcon:UISkin;
      
      private var warContainer:Sprite;
      
      private var _curArea:int;
      
      private var leftSkin:UISkin;
      
      private var rightSkin:UISkin;
      
      private var areaSpt:UISprite;
      
      public function ServiceChallengeScene()
      {
         super();
         isLive = false;
         this.warContainer = new Sprite();
         addChild(this.warContainer);
         this.btn_back = new Button("",null,45,UIManager.getMultiUISkin("btn_return"));
         this.btn_back.x = Core.stgW - this.btn_back.width - 10;
         this.btn_back.y = 10;
         addChild(this.btn_back);
         this.BGIcon = UIManager.getUISkin("mainPeakKingBg");
         this.warContainer.addChild(this.BGIcon);
         var _loc1_:MovieClip = AssetManager.getMc("serviceChallenge.Horn");
         _loc1_.x = 980;
         _loc1_.y = 41;
         this.warContainer.addChild(_loc1_);
         this.leftSkin = UIManager.getUISkin("tf_addUp");
         addChild(this.leftSkin);
         this.leftSkin.x = 350 - 15;
         this.leftSkin.y = 10;
         this.rightSkin = UIManager.getUISkin("tf_addUp");
         addChild(this.rightSkin);
         this.rightSkin.x = 1100 + 15;
         this.rightSkin.y = 10;
         var _loc2_:UISkin = UIManager.getUISkin("peakMainDiTxt");
         _loc2_.x = 550;
         _loc2_.y = 10;
         this.warContainer.addChild(_loc2_);
         this.titleBg = UIManager.getUISkin("peakMainjieTxt");
         this.titleBg.x = 645;
         this.titleBg.y = 10;
         this.warContainer.addChild(this.titleBg);
         this.areaSpt = new UISprite();
         this.warContainer.addChild(this.areaSpt);
         this.initTopButton();
         this.numContainer = new UISprite();
         this.numContainer.x = 590;
         this.numContainer.y = 10;
         this.warContainer.addChild(this.numContainer);
         this.challengeBattle = new ServiceChallengeBattleInfo();
         this.challengeBattle.x = 360;
         this.challengeBattle.y = 30;
         this.warContainer.addChild(this.challengeBattle);
         var _loc3_:String = "ServiceChallenge_Tab";
         this.initBottomButton();
         AppFacade.instance.registerMediator(new ServiceChallengeMediator(this));
         this.warContainer.addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         this.warContainer.addEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         var _loc2_:Number = this.BGIcon.width - Core.stgW;
         var _loc3_:Number = this.BGIcon.height - Core.stgH;
         if(_loc2_ == 0 && _loc3_ == 0)
         {
            return;
         }
         this.warContainer.startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         this.warContainer.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         this.warContainer.stopDrag();
      }
      
      private function formatNumber(param1:int) : String
      {
         var _loc2_:String = param1.toString();
         return _loc2_.length > 1 ? _loc2_ : "0" + _loc2_;
      }
      
      private function initBottomButton() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("container_bg");
         _loc1_.setSize(374,132);
         _loc1_.x = 584;
         _loc1_.y = 490;
         this.warContainer.addChild(_loc1_);
         this.btn_updateFightInfo = new Button("",null,110,UIManager.getMultiUISkin("serviceWar_updateFight"));
         this.btn_updateFightInfo.x = 665 + 55;
         this.btn_updateFightInfo.y = 630;
         this.btn_updateFightInfo.visible = false;
         this.btn_updateFightInfo.enabled = false;
         this.btn_updateFightInfo.setToolTip(Globalization.getString("ServiceChallenge.22"));
         this.warContainer.addChild(this.btn_updateFightInfo);
         this.txt_updateCD = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_updateCD.x = 780 + 55;
         this.txt_updateCD.y = 630;
         this.warContainer.addChild(this.txt_updateCD);
         this.btn_clearCD = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         this.btn_clearCD.x = 827 + 55;
         this.btn_clearCD.y = 633;
         this.btn_clearCD.visible = false;
         this.warContainer.addChild(this.btn_clearCD);
         this.box = new UIBox();
         this.box.rowMaxChildrenNumber = 1;
         this.box.lineMaxChildrenNumber = 10;
         this.box.rowSpace = 18;
         this.box.x = 596;
         this.box.y = 596;
         this.warContainer.addChild(this.box);
         var _loc2_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_hero"));
         _loc2_.name = ModuleName.module_role_heroesPannel;
         this.box.addChild(_loc2_);
         var _loc3_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_pet"));
         _loc3_.name = ModuleName.module_PetSceneSprite;
         this.box.addChild(_loc3_);
         var _loc4_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_bag"));
         _loc4_.name = ModuleName.module_backPack;
         this.box.addChild(_loc4_);
         var _loc5_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_formation"));
         _loc5_.name = ModuleName.module_Formation;
         this.box.addChild(_loc5_);
         var _loc6_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_gem"));
         _loc6_.name = ModuleName.MODULE_GEMINLAY;
         this.box.addChild(_loc6_);
         var _loc7_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_strength"));
         _loc7_.name = ModuleName.module_Strengthen;
         this.box.addChild(_loc7_);
         var _loc8_:ImgButton = new ImgButton(UIManager.getMultiUISkin("serviceWar_astrolabe"));
         _loc8_.name = ModuleName.MODULE_ASTROLABE;
         this.box.addChild(_loc8_);
      }
      
      private function initTopButton() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_17");
         _loc1_.setSize(306,46);
         _loc1_.x = 604 - 5;
         _loc1_.y = 60;
         this.warContainer.addChild(_loc1_);
         this.btn_rule = new Button("",null,66,UIManager.getMultiUISkin("serviceWar_rule"));
         this.btn_rule.x = 644 - 5;
         this.btn_rule.y = 75;
         this.warContainer.addChild(this.btn_rule);
         this.btn_support = new Button("",null,66,UIManager.getMultiUISkin("serviceWar_support"));
         this.btn_support.x = 740 - 5;
         this.btn_support.y = 75;
         this.warContainer.addChild(this.btn_support);
         this.btn_score = new Button("",null,66,UIManager.getMultiUISkin("serviceWar_myFightInfo"));
         this.btn_score.x = 838 - 5;
         this.btn_score.y = 75;
         this.warContainer.addChild(this.btn_score);
      }
      
      public function resize() : void
      {
         this.btn_back.x = Core.stgW - this.btn_back.width - 10;
         this.warContainer.x = 0;
         this.warContainer.y = 0;
      }
      
      public function setData(param1:String, param2:String, param3:Boolean, param4:String, param5:int) : void
      {
         var _loc6_:UISkin = null;
         var _loc10_:UISkin = null;
         this.warContainer.addChildAt(this.BGIcon,0);
         this._curArea = param5;
         while(this.areaSpt.numChildren)
         {
            this.areaSpt.removeChildAt(0);
         }
         var _loc7_:Array = ["northFightTxt","westFightTxt","eastFightTxt","southFightTxt"];
         if(this._curArea == 5)
         {
            _loc6_ = UIManager.getUISkin("finalFightTxt");
            this.areaSpt.addChild(_loc6_);
            _loc6_.x = 25;
         }
         else
         {
            _loc6_ = UIManager.getUISkin("normalFightTxt");
            this.areaSpt.addChild(_loc6_);
            _loc6_.x = 35;
            _loc6_ = UIManager.getUISkin(_loc7_[this._curArea - 1]);
            this.areaSpt.addChild(_loc6_);
         }
         this.areaSpt.x = 700;
         this.areaSpt.y = 110;
         clearAllChild(this.numContainer);
         var _loc8_:int = param4.length;
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            _loc10_ = UIManager.getUISkin("war" + param4.charAt(_loc9_));
            _loc10_.x = _loc9_ * 26 + (_loc8_ == 1 ? 15 : 0);
            this.numContainer.addChild(_loc10_);
            _loc9_++;
         }
         this.leftSkin.visible = this.rightSkin.visible = this._curArea < 5;
      }
      
      override public function show(param1:Object) : void
      {
         addEventListener(MouseEvent.CLICK,this.clickHandler);
         this.showHandler && this.showHandler(param1);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
      }
      
      override public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ServiceChallengeMediator.NAME);
         super.dispose();
      }
   }
}

