package game.modules.rapidWay
{
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.GlobalDataManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.user.VIPManager;
   
   public class CheckRapidWayOpen
   {
      
      public static const OPEN_LEVEL:int = 20;
      
      public function CheckRapidWayOpen()
      {
         super();
      }
      
      public static function checkModuleRapidWay(param1:String) : Boolean
      {
         var _loc2_:int = getFunNodeByModuleName(param1);
         var _loc3_:int = MainData.getInstance().userData.vip;
         var _loc4_:int = VIPManager.instance.getVIPDataByVIP(_loc3_).getRapidWayVip();
         var _loc5_:int = MainData.getInstance().groupData.roleModle.level;
         if(_loc4_ == 0)
         {
            return false;
         }
         if(_loc5_ < OPEN_LEVEL)
         {
            return false;
         }
         if(_loc2_ == 0)
         {
            return true;
         }
         return MainData.getInstance().openSwitchData.isAlreadyOpen(_loc2_);
      }
      
      public static function openModule(param1:String) : void
      {
         var _loc3_:int = 0;
         if(param1 == ModuleName.Store_ShopPanelWindow)
         {
            _loc3_ = GlobalDataManager.instance.heroInfo.mapid > 8 ? 8 : GlobalDataManager.instance.heroInfo.mapid;
            AppFacade.instance.sendNotification(NoticeConst.POPUP_STORE,_loc3_);
            return;
         }
         var _loc2_:ModuleParams = new ModuleParams(param1,ModuleParams.act_Open);
         if(param1 == ModuleName.module_SplitEquip || param1 == ModuleName.module_Depot)
         {
            _loc2_.isCenter = false;
         }
         else
         {
            _loc2_.isCenter = true;
         }
         _loc2_.isModel = false;
         if(param1 == ModuleName.module_SplitEquip)
         {
            if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private static function getFunNodeByModuleName(param1:String) : int
      {
         switch(param1)
         {
            case ModuleName.Store_ShopPanelWindow:
               return 0;
            case ModuleName.module_Depot:
            case ModuleName.module_SplitEquip:
               return OpenSwitchEnum.step27;
            case ModuleName.BLACKSMITH:
            case ModuleName.TREASURE_BLACKSMITH:
               return OpenSwitchEnum.step35;
            default:
               return 0;
         }
      }
   }
}

