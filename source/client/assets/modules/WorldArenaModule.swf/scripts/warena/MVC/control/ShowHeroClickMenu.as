package warena.MVC.control
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.modules.MenuInfo;
   import mmo.ui.control.menu.Menu;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import warena.arenaConst.ArenaConst;
   
   public class ShowHeroClickMenu extends SimpleCommand
   {
      
      public function ShowHeroClickMenu()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Point = null;
         var _loc3_:uint = 0;
         switch(param1.getName())
         {
            case ArenaConst.ARENA_SHOW_PLAYER_MENU:
               _loc2_ = param1.getBody().position as Point;
               _loc3_ = uint(param1.getBody().uid);
               if(_loc3_ != MainData.getInstance().groupData.roleModle.hid)
               {
                  Menu.hide();
                  MenuInfo.show(_loc2_.x,_loc2_.y,_loc3_,[1,2,3,4]);
               }
         }
      }
   }
}

