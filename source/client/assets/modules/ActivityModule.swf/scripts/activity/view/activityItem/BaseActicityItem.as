package activity.view.activityItem
{
   import activity.controll.IActivity;
   import activity.view.mc.ActivityTypeAction;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.modules.activity.view.DevilTreeHelpPanel;
   import game.modules.activity.view.win.help.BoatHelpWindow;
   import game.modules.activity.view.win.help.CardShopIntroWin;
   import game.modules.activity.view.win.help.GuildDefendHelp;
   import game.modules.activity.view.win.help.PirateArenaHelp;
   import game.modules.activity.view.win.help.PirateBattleIntro;
   import game.modules.activity.view.win.help.StrongWorldHelpWindow;
   import game.modules.task.model.TeamTools;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityType;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   import util.openModule;
   
   public class BaseActicityItem extends UISprite implements IActivity
   {
      
      private var _activityData:Activity;
      
      protected var joinBtn:Button;
      
      public function BaseActicityItem(param1:Activity)
      {
         super();
         this._activityData = param1;
         this.joinBtn = new Button(Globalization.canyuhuodong,null,90);
         this.joinBtn.addEventListener(MouseEvent.CLICK,this.onJoinHandler);
      }
      
      protected function onJoinHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:ModuleParams = null;
         if(TeamTools.isMopup())
         {
            return;
         }
         if(int(this._activityData.action) == ActivityTypeAction.ARMYGROUP)
         {
            _loc2_ = new ModuleParams(ModuleName.module_ActivityTeamChooserWindow);
            if(PopUpCenter.containsWin(_loc2_.moduleName))
            {
               stage.focus = null;
               _loc2_.action = ModuleParams.act_Close;
            }
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
         else if(int(this._activityData.action) == ActivityTypeAction.SPECIALARMY)
         {
            if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
               return;
            }
            _loc3_ = new ModuleParams(ModuleName.COPY_EliteChooseCopyWindow);
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
         }
         else if(this._activityData.type == ActivityType.LEITAI)
         {
            GameScene.enterScene(GameScene.CHALLENGE);
         }
         else if(this._activityData.type == ActivityType.INTEGRAL_BACK)
         {
            if(ModuleManager.instance.chkModuleIsOpen(ModuleName.INTEGRAL_BACK_MODULE))
            {
               return;
            }
            openModule(ModuleName.INTEGRAL_BACK_MODULE);
         }
         else if(this._activityData.type == ActivityType.STRONG_WORLD_FIGHT)
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_ENTER_STRONGWORLD_FIGHT);
         }
      }
      
      protected function onClickIntroBtn(param1:MouseEvent) : void
      {
         var _loc2_:WindowModel = null;
         var _loc3_:String = null;
         switch(this.activityData.type)
         {
            case ActivityType.BATTLE_GROUND:
               _loc2_ = new PirateBattleIntro();
               _loc3_ = PirateBattleIntro.NAME;
               break;
            case ActivityType.CARD_PLAYGROUND:
               _loc2_ = new CardShopIntroWin();
               _loc3_ = CardShopIntroWin.NAME;
               break;
            case ActivityType.WORLD_TREE:
               _loc2_ = new DevilTreeHelpPanel();
               _loc3_ = DevilTreeHelpPanel.NAME;
               break;
            case ActivityType.STRIDE_BOAT_BATTLE:
               _loc2_ = new BoatHelpWindow();
               _loc3_ = BoatHelpWindow.NAME;
               break;
            case ActivityType.PIRATE_ARENA_BATTLE:
               _loc2_ = new PirateArenaHelp();
               _loc3_ = PirateArenaHelp.NAME;
               break;
            case ActivityType.GUILD_DEFEND:
               _loc2_ = new GuildDefendHelp();
               _loc3_ = GuildDefendHelp.NAME;
               break;
            case ActivityType.STRONG_WORLD_FIGHT:
               _loc2_ = new StrongWorldHelpWindow();
               _loc3_ = StrongWorldHelpWindow.NAME;
         }
         if(!_loc2_)
         {
            return;
         }
         PopUpCenter.addPopUp(_loc3_,_loc2_,true,true);
      }
      
      public function get isShowBtn() : Boolean
      {
         if(this.activityData.type == ActivityType.FULI || this.activityData.type == ActivityType.ROB_MONSTER)
         {
            return false;
         }
         return true;
      }
      
      public function showBtns() : void
      {
         if(!this.isShowBtn)
         {
            return;
         }
         this.updateJoinBtnStatus(true);
      }
      
      public function updateJoinBtnStatus(param1:Boolean) : void
      {
         this.addChild(this.joinBtn);
         if(param1)
         {
            this.joinBtn.text = Globalization.canyuhuodong;
            this.joinBtn.enabled = true;
         }
         else
         {
            this.joinBtn.text = Globalization.huodongweikaiqi;
            this.joinBtn.enabled = false;
         }
      }
      
      public function removeBtns() : void
      {
         var _loc1_:DisplayObject = null;
         this.joinBtn.unSetToolTip();
         this.parent && this.parent.removeChild(this);
         while(this.numChildren > 0)
         {
            _loc1_ = this.getChildAt(0);
            _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
            if(_loc1_ is MovieClip)
            {
               MovieClip(_loc1_).stop();
            }
         }
      }
      
      public function get diffX() : int
      {
         if(!this.isShowBtn)
         {
            return 0;
         }
         return this.width;
      }
      
      public function get activityData() : Activity
      {
         return this._activityData;
      }
   }
}

