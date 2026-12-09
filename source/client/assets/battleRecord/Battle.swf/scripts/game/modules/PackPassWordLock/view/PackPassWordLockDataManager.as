package game.modules.PackPassWordLock.view
{
   import game.data.MainData;
   import game.modules.PackPassWordLock.proxy.PackPassWordLockProxy;
   import game.mvc.AppFacade;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   
   public class PackPassWordLockDataManager
   {
      
      private static var _instance:PackPassWordLockDataManager;
      
      public function PackPassWordLockDataManager(param1:PrivateClass)
      {
         super();
      }
      
      public static function getInstance() : PackPassWordLockDataManager
      {
         if(!_instance)
         {
            _instance = new PackPassWordLockDataManager(new PrivateClass());
         }
         return _instance;
      }
      
      public static function getProxy() : PackPassWordLockProxy
      {
         return AppFacade.instance.retrieveProxy(PackPassWordLockProxy.NAME) as PackPassWordLockProxy;
      }
      
      public function popUpLockWindow(param1:Boolean = false) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:PopUpWindow = null;
         var _loc4_:int = MainData.getInstance().packPassWordLockData.state;
         var _loc5_:PopUpWindow = null;
         if(param1)
         {
            if(_loc4_ == 1)
            {
               if(!PopUpCenter.containsWin(PackPassWordLockA.NAME))
               {
                  _loc5_ = new PackPassWordLockA();
                  PopUpCenter.addPopUp(PackPassWordLockA.NAME,_loc5_,true,true);
                  _loc2_ = true;
               }
            }
            else if(_loc4_ == 2 || _loc4_ == 3)
            {
               if(!PopUpCenter.containsWin(PackPassWordLockE.NAME))
               {
                  _loc5_ = new PackPassWordLockE();
                  PopUpCenter.addPopUp(PackPassWordLockE.NAME,_loc5_,true,true);
                  _loc2_ = true;
               }
            }
            else if(_loc4_ == 0 || _loc4_ == 4)
            {
               if(!PopUpCenter.containsWin(PackPassWordLockC.NAME))
               {
                  _loc5_ = new PackPassWordLockC();
                  PopUpCenter.addPopUp(PackPassWordLockC.NAME,_loc5_,true,true);
                  _loc2_ = true;
               }
            }
         }
         else
         {
            switch(_loc4_)
            {
               case 0:
                  if(!PopUpCenter.containsWin(PackPassWordLockA.NAME))
                  {
                     _loc5_ = new PackPassWordLockA();
                     PopUpCenter.addPopUp(PackPassWordLockA.NAME,_loc5_,true,true);
                     _loc2_ = true;
                  }
                  break;
               case 2:
                  if(!PopUpCenter.containsWin(PackPassWordLockE.NAME))
                  {
                     _loc5_ = new PackPassWordLockE();
                     PopUpCenter.addPopUp(PackPassWordLockE.NAME,_loc5_,true,true);
                     _loc2_ = true;
                  }
            }
         }
         return _loc2_;
      }
   }
}

class PrivateClass
{
   
   public function PrivateClass()
   {
      super();
   }
}
