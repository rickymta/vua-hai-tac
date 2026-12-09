package servicechallengeworship.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.mainUI.component.SpecialImgButton;
   import game.modules.serviceChallenge.command.ServerChallengeCommand;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import servicechallengeworship.commands.ServiceChallengeCommand;
   import servicechallengeworship.compent.ServiceChallengeWorshipUserIcon;
   import servicechallengeworship.mediator.ServiceChallengeWorshipMediator;
   import servicechallengeworship.proxy.ServiceChallengeWorshipProxy;
   import util.Globalization;
   
   public class ServiceChallengeWorshipWindow extends ModulePart
   {
      
      public const items:Vector.<ServiceChallengeWorshipUserIcon> = new Vector.<ServiceChallengeWorshipUserIcon>();
      
      public const item1:ServiceChallengeWorshipUserIcon = new ServiceChallengeWorshipUserIcon();
      
      public const item2:ServiceChallengeWorshipUserIcon = new ServiceChallengeWorshipUserIcon();
      
      public const item3:ServiceChallengeWorshipUserIcon = new ServiceChallengeWorshipUserIcon();
      
      private var intro:Label;
      
      public var btn:Button;
      
      public var treatBtn:Button;
      
      private var pkTitle:UISkin;
      
      private var pkNum:Sprite;
      
      public var viewPkBtn:DisplayObject;
      
      public var exitBtn:DisplayObject;
      
      public var formationBtn:ImgButton;
      
      private var icon:DisplayObject;
      
      public var worshipPerDay:ImgButton;
      
      public var fightChampBtn:ImgButton;
      
      public function ServiceChallengeWorshipWindow()
      {
         var _loc1_:DisplayObject = null;
         super();
         this.isLive = false;
         _loc1_ = addChild(UIManager.getUISkin("ServiceChallengeWorshipBg"));
         this.item1.x = 650;
         this.item1.y = -45;
         addChild(this.item1);
         this.item2.x = 310;
         addChild(this.item2);
         this.item3.x = 990;
         addChild(this.item3);
         this.items.push(this.item1,this.item2,this.item3);
         this.btn = addChild(new Button("",null,70,UIManager.getMultiUISkin("ServiceChallengeIcon10"))) as Button;
         this.worshipPerDay = new ImgButton(UIManager.getMultiUISkin("worshipPerdayBtn"));
         this.addChild(this.worshipPerDay);
         this.fightChampBtn = new ImgButton(UIManager.getMultiUISkin("ChampFightBtn"));
         this.addChild(this.fightChampBtn);
         this.fightChampBtn.setToolTip(Globalization.getString("peeknessFight.35"));
         this.treatBtn = addChild(new Button("",null,70,UIManager.getMultiUISkin("ServiceChallengeIcon11"))) as Button;
         this.treatBtn.setToolTip(Globalization.getString("servicechallengeworship.4"));
         this.btn.visible = this.treatBtn.visible = false;
         this.pkTitle = addChild(UIManager.getUISkin("ServiceChallengeIcon4")) as UISkin;
         this.pkNum = addChild(new Sprite()) as Sprite;
         this.viewPkBtn = addChild(new SpecialImgButton(UIManager.getMultiUISkin("ServiceChallengeIcon6")));
         this.exitBtn = addChild(new SpecialImgButton(UIManager.getMultiUISkin("btn_return")));
         this.viewPkBtn.visible = false;
         this.formationBtn = new ImgButton(UIManager.getMultiUISkin("formation2"));
         addChild(this.formationBtn);
         this.stageResize();
         AppFacade.instance.registerMediator(new ServiceChallengeWorshipMediator(ServiceChallengeWorshipMediator.NAME,this));
         AppFacade.instance.registerProxy(new ServiceChallengeWorshipProxy(ServiceChallengeWorshipProxy.NAME));
         AppFacade.instance.registerMultiCommand(ServiceChallengeCommand,NoticeConst.CS_SERVICEOLYMPIC_GETTEMPLEINFO,NoticeConst.CS_SERVICEOLYMPIC_LEAVEMSG,NoticeConst.CS_SERVICEOLYMPIC_GETWORSHIPUSERS,NoticeConst.CS_SERVICEOLYMPIC_WORSHIP,NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY,NoticeConst.CS_STRIDE_WORSHIP_PERDAY,NoticeConst.CS_FIGHT_GETCHAMPINFO,NoticeConst.CS_FIGHTWITH_CHAMP,NoticeConst.CS_GET_FIGHT_CHAMPINFO,NoticeConst.CS_TOGETFIGHTCHAMP_AWARD);
         AppFacade.instance.registerCommand(NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY,ServerChallengeCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_STRIDE_WORSHIP_PERDAY,ServerChallengeCommand);
      }
      
      public function stageResize() : void
      {
         this.item1.x = (Core.stgW >> 1) + 30 * 1;
         this.item1.x = 660 - Math.min(340,Math.max(0,1260 - Core.stgW));
         this.item1.y = -45;
         this.item2.x = (Core.stgW >> 1) - 320 * 1;
         this.item2.x = 340 - Math.min(340,Math.max(0,1260 - Core.stgW));
         this.item3.x = (Core.stgW >> 1) + 360 * 1;
         this.item3.x = 990 - Math.min(340,Math.max(0,1260 - Core.stgW));
         this.btn.x = this.treatBtn.x = (Core.stgW >> 1) + 10 * Core.stgW / 1260;
         this.btn.y = this.treatBtn.y = (Core.stgH >> 1) + 200 * Core.stgH / 660;
         this.worshipPerDay.x = this.btn.x + this.btn.width + 12;
         this.worshipPerDay.y = this.btn.y;
         this.fightChampBtn.x = this.worshipPerDay.x + this.worshipPerDay.width + 12;
         this.fightChampBtn.y = this.btn.y - 3;
         this.pkTitle.x = (Core.stgW >> 1) - 55 * Core.stgW / 1260;
         this.pkTitle.y = 10;
         this.pkNum.x = this.pkTitle.x + 45;
         this.pkNum.y = 14;
         this.viewPkBtn.x = Math.max(0,Core.stgW - 145);
         this.viewPkBtn.y = 10;
         this.exitBtn.x = Math.max(0,Core.stgW - 65);
         this.exitBtn.y = 10;
         this.formationBtn.x = this.exitBtn.x - 98 - 40;
         this.formationBtn.y = 11;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ServiceChallengeWorshipMediator.NAME);
         AppFacade.instance.removeProxy(ServiceChallengeWorshipProxy.NAME);
         AppFacade.instance.removeMultiCommand(ServiceChallengeCommand,NoticeConst.CS_SERVICEOLYMPIC_GETTEMPLEINFO,NoticeConst.CS_SERVICEOLYMPIC_LEAVEMSG,NoticeConst.CS_SERVICEOLYMPIC_GETWORSHIPUSERS,NoticeConst.CS_SERVICEOLYMPIC_WORSHIP);
         super.dispose();
      }
      
      public function setPkNum(param1:int) : void
      {
         var _loc3_:UISkin = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(this.pkNum.numChildren != 0)
         {
            this.pkNum.removeChildAt(0);
         }
         if(param1 < 0 || param1 > 99)
         {
            return;
         }
         var _loc2_:int = 24;
         if(param1 < 10)
         {
            _loc3_ = this.pkNum.addChild(UIManager.getUISkin("war" + param1)) as UISkin;
            _loc3_.x = _loc2_ >> 1;
         }
         else
         {
            _loc4_ = int(param1 / 10);
            _loc5_ = param1 % 10;
            _loc3_ = this.pkNum.addChild(UIManager.getUISkin("war" + _loc4_)) as UISkin;
            _loc3_ = this.pkNum.addChild(UIManager.getUISkin("war" + _loc5_)) as UISkin;
            _loc3_.x = _loc2_;
         }
      }
   }
}

