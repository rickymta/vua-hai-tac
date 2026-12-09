package ServiceChallengeGuildWorship.view
{
   import ServiceChallengeGuildWorship.mediator.CrossServerTeamWorshipMediator;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.mainUI.component.SpecialImgButton;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import util.Globalization;
   
   public class CrossServerTeamWorshipWindow extends UISprite implements IModulePart
   {
      
      private var BtnLevel:SpecialImgButton;
      
      private var BtnLookGains:SpecialImgButton;
      
      private var WorshipTitle:UISkin;
      
      private var pkNum:UISprite;
      
      public var showHandler:Function;
      
      public var personItem:CrossServerWorshipPerson;
      
      public var worshipBtn:Button;
      
      public var dayWorshipBtn:Button;
      
      public var teamMemArr:Array = [];
      
      public var serverId:int;
      
      public function CrossServerTeamWorshipWindow()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("CrossServerchallengeGuildWorshipUi11");
         this.addChild(_loc1_);
         this.WorshipTitle = UIManager.getUISkin("CrossServerchallengeGuildWorshipUi7");
         this.WorshipTitle.x = this.width - this.WorshipTitle.width >> 1;
         this.WorshipTitle.y = 10;
         this.addChild(this.WorshipTitle);
         this.pkNum = new UISprite();
         this.addChild(this.pkNum);
         this.BtnLookGains = new SpecialImgButton(UIManager.getMultiUISkin("challengeGuildWorshipUi1"));
         this.BtnLookGains.x = this.width - 140;
         this.BtnLookGains.y = 10;
         this.addChild(this.BtnLookGains);
         this.BtnLookGains.addEventListener(MouseEvent.CLICK,this.onClickLook);
         this.BtnLevel = new SpecialImgButton(UIManager.getMultiUISkin("btn_return"));
         this.BtnLevel.x = this.width - 60;
         this.BtnLevel.y = 10;
         this.addChild(this.BtnLevel);
         this.BtnLevel.addEventListener(MouseEvent.CLICK,this.onLevel);
         this.personItem = new CrossServerWorshipPerson(UIManager.getUISkin("challengeGuildWorshipUi8"));
         this.personItem.x = 80;
         this.personItem.y = 65;
         this.personItem.changeBtn.visible = false;
         this.addChild(this.personItem);
         this.worshipBtn = new Button("",null,70,UIManager.getMultiUISkin("challengeGuildWorshipUi3"));
         this.worshipBtn.x = 70;
         this.worshipBtn.y = 312;
         this.worshipBtn.setToolTip(Globalization.getString("ChallageGuildMatch.37"));
         this.addChild(this.worshipBtn);
         this.worshipBtn.addEventListener(MouseEvent.CLICK,this.worshipHandler);
         this.dayWorshipBtn = new Button("",null,70,UIManager.getMultiUISkin("CrossServerchallengeDayBtn"));
         this.dayWorshipBtn.x = 195;
         this.dayWorshipBtn.y = 312;
         this.addChild(this.dayWorshipBtn);
         AppFacade.instance.registerMediator(new CrossServerTeamWorshipMediator(this));
      }
      
      private function onClickLook(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.TEAM_CHALLENGE_SCENCE_WINDOW);
      }
      
      private function worshipHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().userData.uid);
         var _loc3_:int = int(MainData.getInstance().teamChallengeData.serverId);
         var _loc4_:int = 0;
         while(_loc4_ < this.teamMemArr.length)
         {
            if(_loc2_ == int(this.teamMemArr[_loc4_]) && this.serverId == _loc3_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("crossServerTeam.10"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc4_++;
         }
         var _loc5_:CrossGuildWorshipTreat = new CrossGuildWorshipTreat();
         PopUpCenter.addPopUp(CrossGuildWorshipTreat.NAME,_loc5_,true,true);
      }
      
      private function onLevel(param1:MouseEvent) : void
      {
         GameScene.closeScene(GameScene.MODULE_CROSSTEAMWORSHIPWINDOW);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler();
      }
      
      public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CrossServerTeamWorshipMediator.NAME);
      }
      
      public function stageResize() : void
      {
         this.WorshipTitle.x = (Core.stgW >> 1) - 55 * Core.stgW / 1260;
         this.WorshipTitle.y = 10;
         this.pkNum.x = this.WorshipTitle.x + 45;
         this.pkNum.y = 14;
         this.BtnLookGains.x = Core.stgW - 145;
         this.BtnLookGains.y = 10;
         this.BtnLevel.x = Core.stgW - 65;
         this.BtnLevel.y = 10;
      }
      
      public function setPkNum(param1:int) : void
      {
         var _loc3_:UISkin = null;
         var _loc4_:UISkin = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         while(this.pkNum.numChildren != 0)
         {
            this.pkNum.removeChildAt(0);
         }
         if(param1 < 0 || param1 > 99)
         {
            return;
         }
         var _loc2_:int = 1080;
         if(param1 < 10)
         {
            _loc3_ = this.pkNum.addChild(UIManager.getUISkin("war" + param1)) as UISkin;
            this.pkNum.x = 540;
            this.pkNum.y = 14;
         }
         else
         {
            _loc5_ = int(param1 / 10);
            _loc6_ = param1 % 10;
            _loc3_ = this.pkNum.addChild(UIManager.getUISkin("war" + _loc5_)) as UISkin;
            _loc4_ = this.pkNum.addChild(UIManager.getUISkin("war" + _loc6_)) as UISkin;
            _loc4_.x = 22;
            this.pkNum.x = 527;
            this.pkNum.y = 14;
         }
      }
   }
}

