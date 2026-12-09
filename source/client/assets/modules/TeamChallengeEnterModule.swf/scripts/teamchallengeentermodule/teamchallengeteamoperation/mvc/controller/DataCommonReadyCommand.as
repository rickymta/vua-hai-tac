package teamchallengeentermodule.teamchallengeteamoperation.mvc.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.DataProxy;
   
   public class DataCommonReadyCommand extends SimpleCommand implements ICommand
   {
      
      public function DataCommonReadyCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._dataProxy.dataCommonReady();
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

