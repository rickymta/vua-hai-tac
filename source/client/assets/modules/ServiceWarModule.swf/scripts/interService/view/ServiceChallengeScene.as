package interService.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import interService.mediator.ServiceChallengeMediator;
   import interService.view.ui.BattleProgress;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabButton;
   import util.Globalization;
   import util.createLabel;
   import util.time.ITimeManager;
   import util.time.TimeManager;
   
   public class ServiceChallengeScene extends UISprite implements IModulePart
   {
      
      public var challengeBattle:ServiceChallengeBattleInfo;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var btn_back:Button;
      
      public var btn_good:TabButton;
      
      public var btn_bad:TabButton;
      
      public var txt_systemTime:Label;
      
      public var pro_battle:BattleProgress;
      
      private var numContainer:UISprite;
      
      public var btn_rule:Button;
      
      public var btn_support:DisplayObject;
      
      public var btn_score:DisplayObject;
      
      private var systemTimer:Timer;
      
      private var titleBg:UISkin;
      
      public var btn_updateFightInfo:Button;
      
      public var txt_updateCD:Label;
      
      public var btn_clearCD:ImgButton;
      
      public var box:UIBox;
      
      private var BGIcon:UISkin;
      
      private var warContainer:Sprite;
      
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
         var _loc1_:MovieClip = AssetManager.getMc("serviceChallenge.Horn");
         _loc1_.x = 937;
         _loc1_.y = 41;
         this.warContainer.addChild(_loc1_);
         this.titleBg = UIManager.getUISkin("serviceWar_part");
         this.titleBg.x = 602;
         this.titleBg.y = 10;
         this.warContainer.addChild(this.titleBg);
         this.initTopButton();
         this.numContainer = new UISprite();
         this.numContainer.x = 648;
         this.numContainer.y = 14;
         this.warContainer.addChild(this.numContainer);
         this.challengeBattle = new ServiceChallengeBattleInfo();
         this.challengeBattle.x = 360;
         this.challengeBattle.y = 30;
         this.warContainer.addChild(this.challengeBattle);
         var _loc2_:String = "ServiceChallenge_Tab";
         this.btn_good = new TabButton("",UIManager.getMultiUISkin("serviceWar_good"),_loc2_);
         this.btn_good.x = 685;
         this.btn_good.y = 174;
         this.warContainer.addChild(this.btn_good);
         this.btn_bad = new TabButton("",UIManager.getMultiUISkin("serviceWar_bad"),_loc2_);
         this.btn_bad.x = 795;
         this.btn_bad.y = 174;
         this.warContainer.addChild(this.btn_bad);
         this.txt_systemTime = createLabel("",695,470,152,this,"center",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.initBottomButton();
         AppFacade.instance.registerMediator(new ServiceChallengeMediator(this));
         this.systemTimer = new Timer(1000);
         this.systemTimer.addEventListener(TimerEvent.TIMER,this.timeChangeHandler);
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
      
      private function timeChangeHandler(param1:TimerEvent) : void
      {
         var _loc2_:ITimeManager = TimeManager.getInstance();
         var _loc3_:String = this.formatNumber(_loc2_.getHour());
         var _loc4_:String = this.formatNumber(_loc2_.getMinutes());
         var _loc5_:String = this.formatNumber(_loc2_.getSeconds());
         this.txt_systemTime.text = Globalization.getString("ServiceChallenge.21") + _loc3_ + "：" + _loc4_ + "：" + _loc5_;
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
         this.pro_battle = new BattleProgress();
         this.pro_battle.x = 604;
         this.pro_battle.y = 520;
         this.warContainer.addChild(this.pro_battle);
         this.btn_updateFightInfo = new Button("",null,110,UIManager.getMultiUISkin("serviceWar_updateFight"));
         this.btn_updateFightInfo.x = 710;
         this.btn_updateFightInfo.y = 568;
         this.btn_updateFightInfo.visible = false;
         this.btn_updateFightInfo.setToolTip(Globalization.getString("ServiceChallenge.22"));
         this.warContainer.addChild(this.btn_updateFightInfo);
         this.txt_updateCD = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_updateCD.x = 823;
         this.txt_updateCD.y = 570;
         this.warContainer.addChild(this.txt_updateCD);
         this.btn_clearCD = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         this.btn_clearCD.x = 870;
         this.btn_clearCD.y = 571;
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
         _loc1_.x = 604;
         _loc1_.y = 86;
         this.warContainer.addChild(_loc1_);
         this.btn_rule = new Button("",null,66,UIManager.getMultiUISkin("serviceWar_rule"));
         this.btn_rule.x = 644;
         this.btn_rule.y = 100;
         this.warContainer.addChild(this.btn_rule);
         this.btn_support = new Button("",null,66,UIManager.getMultiUISkin("serviceWar_support"));
         this.btn_support.x = 740;
         this.btn_support.y = 100;
         this.warContainer.addChild(this.btn_support);
         this.btn_score = new Button("",null,66,UIManager.getMultiUISkin("serviceWar_myFightInfo"));
         this.btn_score.x = 838;
         this.btn_score.y = 100;
         this.warContainer.addChild(this.btn_score);
      }
      
      public function resize() : void
      {
         this.btn_back.x = Core.stgW - this.btn_back.width - 10;
         this.warContainer.x = 0;
         this.warContainer.y = 0;
      }
      
      public function setData(param1:String, param2:String, param3:Boolean, param4:String) : void
      {
         var _loc7_:UISkin = null;
         if(param3)
         {
            this.BGIcon = UIManager.getUISkin("bg_ZT014");
         }
         else
         {
            this.BGIcon = UIManager.getUISkin("bg_ZT013");
         }
         this.warContainer.addChildAt(this.BGIcon,0);
         clearAllChild(this.numContainer);
         var _loc5_:int = param4.length;
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = UIManager.getUISkin("war" + param4.charAt(_loc6_));
            _loc7_.x = _loc6_ * 26 + (_loc5_ == 1) ? 15 : 0;
            this.numContainer.addChild(_loc7_);
            _loc6_++;
         }
         this.challengeBattle.txt_state.htmlText = "<b>" + param2 + "</b>";
         this.challengeBattle.txt_state.visible = true;
      }
      
      public function show(param1:Object) : void
      {
         this.systemTimer.start();
         addEventListener(MouseEvent.CLICK,this.clickHandler);
         this.showHandler && this.showHandler(param1);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
      }
      
      public function close() : void
      {
         this.systemTimer.stop();
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         this.systemTimer.removeEventListener(TimerEvent.TIMER,this.timeChangeHandler);
         this.systemTimer = null;
         AppFacade.instance.removeMediator(ServiceChallengeMediator.NAME);
         super.dispose();
      }
   }
}

