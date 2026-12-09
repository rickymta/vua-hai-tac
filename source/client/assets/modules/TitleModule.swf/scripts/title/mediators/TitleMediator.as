package title.mediators
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import title.commands.TitleCommand;
   import title.proxys.TitleProxy;
   import title.view.TitleWindow;
   
   public class TitleMediator extends Mediator
   {
      
      public static const NAME:String = "TitleMediator";
      
      private var _viewComponent:TitleWindow;
      
      public function TitleMediator(param1:TitleWindow = null)
      {
         super(NAME);
         this._viewComponent = param1;
         this._viewComponent.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         this._viewComponent.setTitleList(MainData.getInstance().titeList.getTitleList());
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SET_TITEL,NoticeConst.SC_DELETE_TITLE,NoticeConst.SC_ACHIEVEMENTS_SETUSERSHOWTITLEID];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SET_TITEL:
               this._viewComponent.setTitle();
               break;
            case NoticeConst.SC_DELETE_TITLE:
               this._viewComponent.deleteTitle();
               break;
            case NoticeConst.SC_ACHIEVEMENTS_SETUSERSHOWTITLEID:
               this._viewComponent.changeTitle();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function~");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(TitleProxy.NAME))
         {
            facade.registerProxy(new TitleProxy());
         }
         facade.registerCommand(NoticeConst.CS_SET_TITEL,TitleCommand);
         facade.registerCommand(NoticeConst.CS_DELETE_TITLE,TitleCommand);
         facade.registerCommand(NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID,TitleCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_SET_TITEL);
         facade.removeCommand(NoticeConst.CS_DELETE_TITLE);
         facade.removeCommand(NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID);
      }
   }
}

