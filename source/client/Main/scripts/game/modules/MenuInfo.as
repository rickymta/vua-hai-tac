package game.modules
{
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.event.ListEvent;
   import util.Globalization;
   
   public class MenuInfo
   {
      
      public static const SHOWINFO:int = 1;
      
      public static const ADDFRIEND:int = 2;
      
      public static const CHAT_PRIVATE:int = 3;
      
      public static const SHIELD:int = 4;
      
      public static const RESISTMASTER:int = 5;
      
      public static const WIN_CHAT_PRIVATE:int = 6;
      
      public function MenuInfo()
      {
         super();
      }
      
      public static function getMenuData(param1:int, param2:Array, param3:int = 0) : Array
      {
         var _loc7_:Object = null;
         var _loc4_:Array = [];
         var _loc5_:int = int(param2.length);
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = getMenu(param2[_loc6_],param1,param3);
            (_loc7_) && _loc4_.push(_loc7_);
            _loc6_++;
         }
         return _loc4_;
      }
      
      private static function getMenu(param1:int, param2:int, param3:int = 0) : Object
      {
         switch(param1)
         {
            case SHOWINFO:
               return {
                  "label":Globalization.getString("menu.1"),
                  "data":SHOWINFO,
                  "target":param2,
                  "server":param3
               };
            case ADDFRIEND:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
               {
                  return {
                     "label":Globalization.getString("menu.6"),
                     "data":ADDFRIEND,
                     "target":param2,
                     "server":param3
                  };
               }
               break;
            case CHAT_PRIVATE:
               return {
                  "label":Globalization.getString("menu.2"),
                  "data":CHAT_PRIVATE,
                  "target":param2,
                  "server":param3
               };
            case SHIELD:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
               {
                  return {
                     "label":Globalization.getString("menu.4"),
                     "data":SHIELD,
                     "target":param2,
                     "server":param3
                  };
               }
               break;
            case RESISTMASTER:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23))
               {
                  return {
                     "label":Globalization.getString("menu.8"),
                     "data":RESISTMASTER,
                     "target":param2,
                     "server":param3
                  };
               }
         }
         return null;
      }
      
      public static function show(param1:Number, param2:Number, param3:int, param4:Array = null, param5:String = "", param6:int = 0) : void
      {
         param5 != "" && UserBaseInfoGroup.instance.addUserBaseInfo(param3,param5);
         Menu.createMenu().addEventListener(ListEvent.selected_Change,selectChange_Handler);
         if(param6 != 0)
         {
            param4 = [SHOWINFO];
         }
         param4 = param4 ? param4 : [SHOWINFO,ADDFRIEND,CHAT_PRIVATE,SHIELD];
         Menu.show(param1,param2,getMenuData(param3,param4,param6));
      }
      
      private static function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         var _loc2_:int = int(param1.data.target);
         var _loc3_:int = int(param1.data.server);
         var _loc4_:AppFacade = AppFacade.instance;
         switch(param1.data.data)
         {
            case CHAT_PRIVATE:
               _loc4_.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[_loc2_,UserBaseInfoGroup.instance.getUNameByUID(_loc2_)]);
               break;
            case SHOWINFO:
               if(_loc3_ == 0)
               {
                  _loc4_.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[_loc2_,UserBaseInfoGroup.instance.getUNameByUID(_loc2_)]);
               }
               else
               {
                  _loc4_.sendNotification(NoticeConst.CS_USER_SERVERUSER_DETAILINFOBYYID,[_loc2_,_loc3_]);
               }
               break;
            case ADDFRIEND:
               _loc4_.sendNotification(NoticeConst.ADD_FRIEND_BYID,_loc2_);
               break;
            case SHIELD:
               _loc4_.sendNotification(NoticeConst.ADD_BLACK,_loc2_);
               break;
            case RESISTMASTER:
               _loc4_.sendNotification(NoticeConst.CS_VASSAL_CONQUER,_loc2_);
         }
      }
   }
}

