package game.modules.groupwar.waroperation.controller
{
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.view.WarOperationMediator;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ModelCommonCommand extends SimpleCommand implements ICommand
   {
      
      public function ModelCommonCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.GROUP_WAR_IS_ATTACK:
               this._dataProxy.fightVO.isAttack = Boolean(param1.getBody());
               this._comp.showPortalsAB(this._dataProxy.fightVO.isAttack);
               break;
            case NoticeConst.GROUP_WAR_PORTAL_STATE:
               if(param1.getBody() == null)
               {
                  this._dataProxy.setNowPortalsState(null);
               }
               else
               {
                  this._dataProxy.setNowPortalsState(String(param1.getBody()));
               }
         }
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      private function get _comp() : WarOperationComp
      {
         return facade.retrieveMediator(WarOperationMediator.NAME).getViewComponent() as WarOperationComp;
      }
   }
}

