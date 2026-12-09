package game.modules.createRole
{
   import flash.utils.Timer;
   import game.data.user.RolesManager;
   import game.manager.GlobalDataManager;
   import game.modules.createRole.data.RoleData;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UserLoginCommand extends SimpleCommand
   {
      
      private var _uid:int;
      
      private var timer:Timer = new Timer(1500,1);
      
      public function UserLoginCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RoleData = RoleData(param1.getBody());
         GlobalDataManager.instance.heroInfo.uid = _loc2_.userID;
         GlobalDataManager.instance.heroInfo.uniqueId = _loc2_.userID.toString();
         GlobalDataManager.instance.heroInfo.name = _loc2_.roleName;
         GlobalDataManager.instance.heroInfo.mapid = _loc2_.last_town_id;
         GlobalDataManager.instance.heroInfo.tx = _loc2_.last_x;
         GlobalDataManager.instance.heroInfo.ty = _loc2_.last_y;
         GlobalDataManager.instance.heroInfo.posState = _loc2_.last_place_type;
         GlobalDataManager.instance.heroInfo.guildIcon = _loc2_.guildIconID;
         GlobalDataManager.instance.heroInfo.guildId = _loc2_.guildID;
         GlobalDataManager.instance.heroInfo.guildName = _loc2_.guildName;
         GlobalDataManager.instance.heroInfo.posId = _loc2_.posId;
         GlobalDataManager.instance.heroInfo.titleId = _loc2_.show_title_id;
         GlobalDataManager.instance.heroInfo.roleTemplateID = _loc2_.roleTemplateID;
         GlobalDataManager.instance.heroInfo.typeid = RolesManager.instance.getRolesImgIDByID(_loc2_.roleTemplateID);
         CreateRoleProxy(facade.retrieveProxy(CreateRoleProxy.NAME)).sendData(_loc2_.userID);
      }
   }
}

