package teamguildchallenge.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import teamguildchallenge.mediator.TeamGuildChallengeMediator;
   import teamguildchallenge.view.ui.BattleProgress;
   import util.Globalization;
   import util.createLabel;
   import util.time.ITimeManager;
   import util.time.TimeManager;
   
   public class GuildChallengeScene extends UISprite implements IModulePart
   {
      
      public var challengeBattle:GuildChallengeBattleInfo;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var btn_back:Button;
      
      public var txt_systemTime:Label;
      
      public var pro_battle:BattleProgress;
      
      private var numContainer:UISprite;
      
      public var btn_rule:Button;
      
      public var btn_support:DisplayObject;
      
      public var btn_score:DisplayObject;
      
      private var systemTimer:Timer;
      
      private var titleBg:UISkin;
      
      public var btn_updateFightInfo:Button;
      
      public var box:UIBox;
      
      private var BGIcon:UISkin;
      
      private var warContainer:Sprite;
      
      public var updateBtn:Button;
      
      public var changeBtn:Button;
      
      private var vsIcon:UISkin;
      
      public var userList:List;
      
      public var updateCdLabel:Label;
      
      public var updateCdParent:Sprite;
      
      public var updateCdBtn:ImgButton;
      
      public function GuildChallengeScene()
      {
         super();
         isLive = false;
         this.warContainer = new Sprite();
         addChild(this.warContainer);
         this.BGIcon = UIManager.getUISkin("TeamChallengeBg");
         this.warContainer.addChildAt(this.BGIcon,0);
         addChild(this.userList = new List(220,100,new ClassFactory(UserListItem),2));
         this.userList.canFouces = this.userList.canSelected = false;
         this.userList.x = 18;
         this.userList.y = 175;
         this.challengeBattle = new GuildChallengeBattleInfo();
         this.challengeBattle.x = 345;
         this.challengeBattle.y = 30;
         this.warContainer.addChild(this.challengeBattle);
         this.btn_back = new Button("",null,45,UIManager.getMultiUISkin("btn_return"));
         this.btn_back.x = Core.stgW - this.btn_back.width - 10;
         this.btn_back.y = 10;
         addChild(this.btn_back);
         var _loc1_:UISkin = UIManager.getUISkin("serviceWar_horn");
         _loc1_.x = 937;
         _loc1_.y = 1;
         this.warContainer.addChild(_loc1_);
         this.titleBg = UIManager.getUISkin("TeamChallengeIcon18");
         this.titleBg.x = 602;
         this.titleBg.y = 10;
         this.warContainer.addChild(this.titleBg);
         this.initTopButton();
         this.numContainer = new UISprite();
         this.numContainer.x = 648;
         this.numContainer.y = 14;
         this.warContainer.addChild(this.numContainer);
         addChild(this.vsIcon = UIManager.getUISkin("TeamChallengeIcon4"));
         this.vsIcon.x = 714;
         this.vsIcon.y = 380;
         addChild(this.updateBtn = new Button("",null,110,UIManager.getMultiUISkin("TeamChallengeUpdateBtn")));
         this.updateBtn.x = 650;
         this.updateBtn.y = 480;
         this.updateBtn.visible = false;
         addChild(this.updateCdParent = new Sprite());
         this.updateCdParent.y = this.updateBtn.y + 20;
         this.updateCdParent.visible = false;
         this.updateCdParent.addChild(this.updateCdLabel = new Label("",TextFormatLib.format_0xffb932_12px));
         this.updateCdParent.addChild(this.updateCdBtn = new ImgButton(UIManager.getMultiUISkin("btn_CD")));
         this.updateCdBtn.x = 60;
         this.updateCdBtn.y = 2;
         addChild(this.changeBtn = new Button("",null,110,UIManager.getMultiUISkin("TeamChallengeChangeOrderBtn")));
         this.changeBtn.x = 800;
         this.changeBtn.y = this.updateBtn.y;
         this.changeBtn.visible = false;
         this.txt_systemTime = createLabel("",677,455,152,this,"center",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.initBottomButton();
         this.systemTimer = new Timer(1000);
         this.systemTimer.addEventListener(TimerEvent.TIMER,this.timeChangeHandler);
         this.warContainer.addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         AppFacade.instance.registerMediator(new TeamGuildChallengeMediator(this));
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
         this.pro_battle.y = 540;
         this.warContainer.addChild(this.pro_battle);
         this.btn_updateFightInfo = new Button(Globalization.getString("guildService.21"),null,64,UIManager.getMultiUISkin("button_big"));
         this.btn_updateFightInfo.x = 740;
         this.btn_updateFightInfo.y = 490;
         this.btn_updateFightInfo.visible = false;
         this.btn_updateFightInfo.setToolTip(Globalization.getString("guildService.11"));
         this.warContainer.addChild(this.btn_updateFightInfo);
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
         this.btn_score = new Button("",null,66,UIManager.getMultiUISkin("TeamChallengeIcon3"));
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
      
      public function setData(param1:String, param2:String, param3:String) : void
      {
         var _loc6_:UISkin = null;
         clearAllChild(this.numContainer);
         var _loc4_:int = param3.length;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = UIManager.getUISkin("war" + param3.charAt(_loc5_));
            _loc6_.x = _loc5_ * 26 + (_loc4_ == 1 ? 14 : 0);
            this.numContainer.addChild(_loc6_);
            _loc5_++;
         }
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
         AppFacade.instance.removeMediator(TeamGuildChallengeMediator.NAME);
         super.dispose();
      }
   }
}

