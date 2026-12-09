package
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class PirateMain extends main
   {
      
      public function PirateMain()
      {
         super();
      }
      
      override protected function importDefinitions() : void
      {
         super.importDefinitions();
      }
      
      override protected function mainStart() : void
      {
         super.mainStart();
         AppFacade.instance.sendNotification(NoticeConst.CS_LOGIN);
      }
   }
}

