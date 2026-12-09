package WorldRes.mediator
{
   import WorldRes.command.CmdGetRoleType;
   import WorldRes.command.CmdGetWorldResAllInfo;
   import WorldRes.command.CmdSignUp;
   import WorldRes.events.WorldResEvent;
   import WorldRes.proxy.WorldResProxy;
   import WorldRes.ui.WorldResView;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.worldRes.WorldResTimeTool;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class WorldResMediator extends PirateMediator
   {
      
      private static const NAME:String = "WorldResMediator";
      
      private var vc:WorldResView = null;
      
      public function WorldResMediator(param1:WorldResView)
      {
         super(NAME,param1);
         this.vc = param1;
         this.vc.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.vc.addEventListener(WorldResEvent.ATTACK,this.onAttack);
         this.vc.addEventListener(WorldResEvent.OPEN_SIGNUP_WIN,this.onOpenSignUpWin);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new WorldResProxy());
         facade.registerCommand(NoticeConst.CS_GUILDWORLDRES_GET_ALL,CmdGetWorldResAllInfo);
         facade.registerCommand(NoticeConst.CS_WORLDRES_SIGNUP,CmdSignUp);
         facade.registerCommand(NoticeConst.CS_GUILD_GET_MEMBER_ROLETYPE,CmdGetRoleType);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILDWORLDRES_GET_ALL,NoticeConst.SC_WORLDRES_SIGNUP,NoticeConst.SC_GUILD_GET_MEMBER_ROLETYPE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:String = null;
         var _loc2_:WorldResProxy = facade.retrieveProxy(WorldResProxy.NAME) as WorldResProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILDWORLDRES_GET_ALL:
               this.vc.setPageNavTotalPage(_loc2_.worldResCount);
               this.vc.setWorldResInfo(_loc2_.worldResModels,WorldResTimeTool.instance.canSignup(),_loc2_.isPresidentOrVice);
               this.vc.startTimer();
               break;
            case NoticeConst.SC_WORLDRES_SIGNUP:
               _loc3_ = "";
               switch(param1.getBody().errorCode)
               {
                  case 10004:
                     _loc3_ = Globalization.getString("WorldRes.15");
                     break;
                  case 10003:
                     _loc3_ = Globalization.getString("WorldRes.16");
                     break;
                  case 10002:
                     _loc3_ = Globalization.getString("WorldRes.17");
                     break;
                  case 10001:
                     _loc3_ = Globalization.getString("WorldRes.18");
                     break;
                  case 10000:
                     _loc3_ = Globalization.getString("WorldRes.19");
                     this.vc.setSignStateText(param1.getBody().resId);
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
               break;
            case NoticeConst.SC_GUILD_GET_MEMBER_ROLETYPE:
               facade.sendNotification(NoticeConst.CS_GUILDWORLDRES_GET_ALL);
         }
      }
      
      private function onAttack(param1:WorldResEvent) : void
      {
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
            return;
         }
         if(this.vc.guildLevel < param1.canAttackLevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("WorldRes.20")});
         }
         else
         {
            facade.sendNotification(NoticeConst.CS_WORLDRES_SIGNUP,param1.resId);
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         var _loc2_:WorldResProxy = facade.retrieveProxy(WorldResProxy.NAME) as WorldResProxy;
         this.vc.setWorldResInfo(_loc2_.worldResModels,WorldResTimeTool.instance.canSignup(),_loc2_.isPresidentOrVice);
      }
      
      private function onOpenSignUpWin(param1:WorldResEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_worldResSignupList,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = param1.resId;
         facade.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
   }
}

