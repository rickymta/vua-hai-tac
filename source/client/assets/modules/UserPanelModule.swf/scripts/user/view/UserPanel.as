package user.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import user.mediator.UserPanelMediator;
   import user.view.achievement.AchievementMain;
   import util.Globalization;
   
   public class UserPanel extends PopUpWindow
   {
      
      public static const NAME:String = "UserPanel";
      
      public var userInfo:UserInfoBoard;
      
      public var userReward:UserRewardInfoPane;
      
      public var achievementMain:AchievementMain;
      
      public var showPanelHandler:Function;
      
      public var closePanelHander:Function;
      
      private var tab:TabPane;
      
      private var userSp:UISprite;
      
      public function UserPanel()
      {
         super(704,474);
         this.allowDrag = true;
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("title_reward").bitmapData);
         pane.x = 1;
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("user.9"),Globalization.getString("user.10"),Globalization.getString("user.11")],0,68,20);
         this.tab.Gap = 0;
         this.tab.setTabVisible(2,false);
         this.tab.x = 10;
         this.tab.y = 20;
         pane.addChild(this.tab);
         _loc1_.setSize(315,this.tab.height);
         _loc1_.x = 2;
         _loc1_.y = -5;
         this.userSp = new UISprite();
         this.tab.addToTab(this.userSp,0);
         this.userInfo = new UserInfoBoard();
         this.userSp.addChild(this.userInfo);
         this.userReward = new UserRewardInfoPane();
         this.userReward.x = 450;
         this.userSp.addChild(this.userReward);
         this.initMediator();
         this.achievementMain = new AchievementMain();
         this.tab.addToTab(this.achievementMain,1);
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new UserPanelMediator(this));
      }
      
      public function getTabVisible(param1:int) : Boolean
      {
         return this.tab.getTabButton(param1).visible;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.achievementMain.show(param1);
         if(param1)
         {
            this.tab.selectedIndex = int(param1) - 1;
         }
         else
         {
            this.tab.selectedIndex = 0;
         }
         this.showPanelHandler && this.showPanelHandler(param1);
      }
      
      override public function close() : void
      {
         super.close();
         this.userReward.btn_pay.enabled = false;
      }
      
      override public function dispose() : void
      {
         this.showPanelHandler = null;
         this.closePanelHander();
         super.dispose();
         if(this.userInfo.roleAffect)
         {
            this.userInfo.roleAffect.gotoAndStop(1);
            this.userInfo.roleAffect.parent && this.userInfo.roleAffect.parent.removeChild(this.userInfo.roleAffect);
            this.userInfo.roleAffect = null;
         }
         if(this.userInfo.roleUpAffect)
         {
            this.userInfo.roleUpAffect.gotoAndStop(1);
            this.userInfo.roleUpAffect.parent && this.userInfo.roleUpAffect.parent.removeChild(this.userInfo.roleUpAffect);
            this.userInfo.roleUpAffect = null;
         }
         AppFacade.instance.removeMediator(UserPanelMediator.NAME);
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = param1;
      }
      
      override public function get height() : Number
      {
         return super.height;
      }
   }
}

