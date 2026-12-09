package game.modules.guildClub.view
{
   import game.data.MainData;
   import game.data.PirateMediator;
   
   public class DonateWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "DonateWindowMediator";
      
      public function DonateWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this.getView().showHander = this.show;
      }
      
      private function show(param1:Object) : void
      {
         var data:Object = param1;
         super.checkDataAvialable(function():void
         {
            getView().btnOk.enabled = true;
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().guildData];
      }
      
      public function getView() : DonateWindow
      {
         return this.viewComponent as DonateWindow;
      }
   }
}

