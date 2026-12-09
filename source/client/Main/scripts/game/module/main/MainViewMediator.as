package game.module.main
{
   import flash.display.DisplayObject;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleOpenParams;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.window.WindowModel;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MainViewMediator extends Mediator
   {
      
      public static var NAME:String = "MainViewMediator";
      
      private var _view:MainView;
      
      public function MainViewMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._view = param2 as MainView;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ModuleParams = null;
         switch(param1.getName())
         {
            case NoticeConst.HANDLE_MODULE:
               this.handlerModule(param1.getBody() as ModuleParams);
               break;
            case NoticeConst.DISPOSE_MODULE:
               this.disposeModule(param1.getBody() as String);
               break;
            case NoticeConst.ENTER_GAME:
               sendNotification(NoticeConst.RETURN_GAMESCENE);
               _loc2_ = new ModuleParams(ModuleName.module_achievementPresention,ModuleParams.act_Open);
               _loc2_.isCenter = true;
               _loc2_.isModel = false;
               sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case NoticeConst.CREATE_MODULE:
               ModuleManager.instance.createModule(param1.getBody() as String);
               break;
            case NoticeConst.EXIT_BATTLE:
            case NoticeConst.GAMESCENE_VISIBLE:
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.HANDLE_MODULE,NoticeConst.ENTER_GAME,NoticeConst.CREATE_MODULE,NoticeConst.DISPOSE_MODULE,NoticeConst.EXIT_BATTLE];
      }
      
      private function handlerSingleModule(param1:String, param2:int, param3:DisplayObject) : void
      {
         var _loc5_:UISprite = null;
         var _loc4_:Boolean = param2 == ModuleParams.act_Open;
         switch(param1)
         {
            case ModuleName.battleField:
            case ModuleName.module_TownMap:
            case ModuleName.module_TownMap_ForTeam:
            case ModuleName.module_WorldResourcesScene:
            case ModuleName.module_WorldPortShipScene:
            case ModuleName.module_WorldMapScene:
            case ModuleName.COPY_MAP:
            case ModuleName.COPY_EliteCopyMapModule:
            case ModuleName.COPY_HeroCopyMapModule:
            case ModuleName.NEW_WORLD_MINE_MODULE:
            case ModuleName.TOWN_TEAM_FIGHT:
            case ModuleName.BLOODY_WAR_MODULE:
            case ModuleName.EXPEDITIONWORD:
            case ModuleName.PEAKEDNESS_MAIN_MODULE:
            case ModuleName.PERTNERORDEAL_MAIN_MODULE:
            case ModuleName.TEAM_CONQUEST_WINDOWN:
            case ModuleName.TEAM_CONQUEST_WINDOWN:
            case ModuleName.MODULE_PIRATE_ARENA_WIN:
            case ModuleName.GUILD_DEFEND_OVER_MODULE:
            case ModuleName.PARTNER_TRIAL_RANK_WINDOW:
               if(_loc4_)
               {
                  _loc5_ = this._view.gameViewLow;
               }
               break;
            case ModuleName.module_Equipment:
            case ModuleName.module_Game_Arena:
            case ModuleName.treasureScene:
            case ModuleName.module_SailBoatModule:
            case ModuleName.MODULE_EXPLORE:
            case ModuleName.CHALLENGE_SCENCE:
            case ModuleName.MODULE_GUILDWAR:
            case ModuleName.SERVICE_CHALLENGE_WORSHIP:
            case ModuleName.ALLBLUE_MODULE:
            case ModuleName.ALL_BLUE_BREED_FISH:
            case ModuleName.PIRATE_BATTLE_FIELD_MODULE:
            case ModuleName.module_ServiceWarModule:
            case ModuleName.module_PetSceneSprite:
            case ModuleName.module_tower_fight:
            case ModuleName.MODULE_PUSHCOPY_MATCH:
            case ModuleName.MODULE_SOUL:
            case ModuleName.MODULE_CARD:
            case ModuleName.MODULE_CRYSTAL:
            case ModuleName.DEVIL_FRUIT_TREE_MODULE:
            case ModuleName.ATTACK_ON_GENERALS_TEAM_MODULE:
            case ModuleName.ATTACK_ON_GENERALS_FIGHT_MODULE:
            case ModuleName.TEAM_CHALLENGE_SCENCE_WINDOWN:
            case ModuleName.MODULE_CROSSTEAMWORSHIPWINDOW:
            case ModuleName.MANLY_MODULE:
            case ModuleName.MODULE_CRUISE:
            case ModuleName.SEA_SOUL_MODULE:
            case ModuleName.CROSS_SERVER_SHIP_FIGHT_MODULE:
            case ModuleName.ELEMENT_SYSYTEM_MODULE:
            case ModuleName.MODULE_GUILDWORSHIPWINDOW:
            case ModuleName.module_SpiritForest:
            case ModuleName.PEAK_KING_MAINSENCEMODULE:
            case ModuleName.HALL_OFFAME_MAINSENCE_MODULE:
            case ModuleName.KINGPEAK_RANK_WINDOW:
            case ModuleName.KING_PEAK_CHAT_MODULE:
            case ModuleName.KINGPEAK_CHOICENESS_MODULE:
               if(_loc4_)
               {
                  _loc5_ = this._view.gameViewMiddle;
               }
               break;
            case ModuleName.Battle:
            case ModuleName.teamWar:
               if(_loc4_)
               {
                  _loc5_ = this._view.gameViewTop;
               }
               break;
            case ModuleName.module_selectRole:
            case ModuleName.module_TownSmallMap:
            case ModuleName.module_UserInfoBox:
            case ModuleName.module_UserTenurePanel:
            case ModuleName.module_BottomButtonModule:
            case ModuleName.module_TopButtonModule:
            case ModuleName.module_UserStateModule:
            case ModuleName.module_TaskTrack:
            case ModuleName.module_Chat:
            case ModuleName.module_TopSpecialButtonModule:
            case ModuleName.module_TopReforceBarModule:
            case ModuleName.MODULE_GROUPWAR:
            case "test_chengjiu":
               _loc5_ = this._view.uiView;
               break;
            case ModuleName.module_BoardCast:
               _loc5_ = this._view.topView;
               break;
            case ModuleName.module_BoardHornOutput:
               _loc5_ = this._view.topView;
               break;
            case ModuleName.module_achievementPresention:
               if(_loc4_)
               {
                  _loc5_ = this._view.topView;
                  break;
               }
            default:
               _loc5_ = this._view.uiView;
         }
         if(_loc5_)
         {
            _loc5_.addChild(param3);
         }
      }
      
      private function disposeModule(param1:String) : void
      {
         if(!ModuleManager.instance.chkContent(param1))
         {
            return;
         }
         var _loc2_:Object = ModuleManager.instance.getContent(param1);
         if(_loc2_ is WindowModel)
         {
            PopUpCenter.disposeWindow(_loc2_ as WindowModel);
         }
         else if(_loc2_ is IModulePart)
         {
            ModuleManager.instance.delContent(param1);
            IModulePart(_loc2_).dispose();
         }
      }
      
      private function handlerModule(param1:ModuleParams) : void
      {
         var _loc4_:IModulePart = null;
         var _loc2_:Boolean = MainData.getInstance().groupData.available;
         if(param1.action == ModuleParams.act_Close && !ModuleManager.instance.chkContent(param1.moduleName))
         {
            return;
         }
         if(!ModuleManager.instance.readyModule(param1.moduleName))
         {
            ModuleManager.instance.handlerModule(param1);
            return;
         }
         var _loc3_:DisplayObject = ModuleManager.instance.getContent(param1.moduleName) as DisplayObject;
         if(_loc3_ is WindowModel)
         {
            switch(param1.action)
            {
               case ModuleParams.act_Open:
                  AppFacade.instance.sendNotification(NoticeConst.OPENREADY_MODULE,new ModuleOpenParams(param1.moduleName,true));
                  PopUpCenter.addPopUp(param1.moduleName,_loc3_ as WindowModel,param1.isCenter,param1.isModel,param1.data);
                  break;
               case ModuleParams.act_Close:
                  PopUpCenter.removePopUp(param1.moduleName);
            }
         }
         else
         {
            _loc4_ = _loc3_ as IModulePart;
            switch(param1.action)
            {
               case ModuleParams.act_Open:
                  AppFacade.instance.sendNotification(NoticeConst.OPENREADY_MODULE,new ModuleOpenParams(param1.moduleName,false));
                  this.handlerSingleModule(param1.moduleName,param1.action,_loc3_);
                  _loc4_.show(param1.data);
                  break;
               case ModuleParams.act_Close:
                  if(_loc4_.isLive)
                  {
                     if(_loc3_.parent)
                     {
                        _loc3_.parent.removeChild(_loc3_);
                        _loc4_.close();
                     }
                  }
                  else
                  {
                     _loc3_.parent && _loc3_.parent.removeChild(_loc3_);
                     ModuleManager.instance.delContent(param1.moduleName);
                     _loc4_.close();
                     _loc4_.dispose();
                  }
            }
         }
      }
   }
}

