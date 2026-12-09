package town.mvc.view
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TownSmallMapMediator extends Mediator
   {
      
      public static var NAME:String = "Module_Town_TownSmallMapMediator";
      
      private var _view:TownSmallMap;
      
      public function TownSmallMapMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as TownSmallMap;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TOWN_SMALLMAP_HEROXY,NoticeConst.TOWN_SMALLMAP_HEROGO,NoticeConst.TASK_HEADSTATE_REFRESH,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.TOWN_SMALLMAP_HEROXY:
               this._view.updateHeroXY(_loc2_.x,_loc2_.y);
               break;
            case NoticeConst.TOWN_SMALLMAP_HEROGO:
               this._view.heroToXY(_loc2_.toX,_loc2_.toY,_loc2_.times);
               break;
            case NoticeConst.TASK_HEADSTATE_REFRESH:
               this._view.refreshHead(param1.getBody());
               break;
            case NoticeConst.STAGE_RESIZE:
               this._view.updatePos();
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
   }
}

