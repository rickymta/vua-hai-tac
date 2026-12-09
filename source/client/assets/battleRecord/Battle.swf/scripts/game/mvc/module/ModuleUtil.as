package game.mvc.module
{
   import flash.display.DisplayObject;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class ModuleUtil
   {
      
      public static var autoCloseWin:Array = [ModuleName.COPY_CHOOSER,ModuleName.module_NPCDialog,ModuleName.Store_ShopPanelWindow,ModuleName.module_TavernModule,ModuleName.BLACKSMITH,ModuleName.module_ResearchWin,ModuleName.module_ConfigFeast,ModuleName.module_ConfigFeastTimes,ModuleName.module_talks,ModuleName.module_Union,ModuleName.Store_ShopPanelWindow];
      
      public function ModuleUtil()
      {
         super();
      }
      
      public static function checkAutoCloseWin() : void
      {
         closeModules(autoCloseWin);
      }
      
      public static function openModules(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1[_loc2_],ModuleParams.act_Open));
            _loc2_++;
         }
      }
      
      public static function closeModules(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(ModuleManager.instance.chkModuleIsOpen(param1[_loc2_]))
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1[_loc2_],ModuleParams.act_Close));
            }
            _loc2_++;
         }
      }
      
      public static function visibleModules(param1:Array, param2:Boolean) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1[_loc3_];
            if(ModuleManager.instance.chkContent(_loc4_))
            {
               DisplayObject(ModuleManager.instance.getContent(_loc4_)).visible = param2;
            }
            _loc3_++;
         }
      }
      
      public static function guildDefendModuleHandler(param1:Array) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            if(ModuleManager.instance.chkContent(_loc3_))
            {
               DisplayObject(ModuleManager.instance.getContent(_loc3_)).visible = true;
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1[_loc2_],ModuleParams.act_Open));
            }
            _loc2_++;
         }
      }
   }
}

