package town.mvc.view
{
   import game.manager.GlobalDataManager;
   import game.model.player.PlayerInfo;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import train.SceneVars;
   
   public class TownImageMediator extends Mediator
   {
      
      public static const NAME:String = "town.mvc.view.TownImageMediator";
      
      public function TownImageMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_UNION_NAME_CHANGE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         var _loc3_:PlayerInfo = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_UNION_NAME_CHANGE:
               _loc2_ = param1.getBody() as String;
               if(_loc2_ != null && _loc2_ != "")
               {
                  GlobalDataManager.instance.heroInfo.guildName = _loc2_;
                  SceneVars.me.info.guildName = _loc2_;
                  _loc3_ = SceneVars.me.info;
                  SceneVars.me.setHead(_loc3_.name,_loc3_.guildName,_loc3_.guildIcon,_loc3_.titleId,_loc3_.vip);
                  SceneVars.me.correctPoint();
               }
         }
      }
   }
}

