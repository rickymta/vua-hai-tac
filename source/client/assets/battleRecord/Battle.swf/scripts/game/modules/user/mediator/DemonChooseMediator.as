package game.modules.user.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.user.control.DemonPanelCommand;
   import game.modules.user.model.DemonPanelProxy;
   import game.modules.user.view.DemonChoosePanel;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DemonChooseMediator extends PirateMediator
   {
      
      public static const NAME:String = "DemonChooseMediator";
      
      public var _heroID:int;
      
      public function DemonChooseMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         this._heroID = int(param1);
         this.getView().setData(MainData.getInstance().spiritGroupData.getForestSpiritList(),this._heroID);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SPIRIT_EQUIP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_SPIRIT_EQUIP:
               this.getView().setData(MainData.getInstance().spiritGroupData.getForestSpiritList(),this._heroID);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new DemonPanelProxy());
         facade.registerCommand(NoticeConst.CS_SPIRIT_EQUIP,DemonPanelCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_SPIRIT_EQUIP);
      }
      
      public function getView() : DemonChoosePanel
      {
         return this.viewComponent as DemonChoosePanel;
      }
   }
}

