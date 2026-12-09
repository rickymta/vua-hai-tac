package game.data.tech
{
   import game.data.MainData;
   import game.data.PirateMediator;
   
   public class UpdateData extends PirateMediator
   {
      
      public function UpdateData()
      {
         super();
      }
      
      public function update() : void
      {
         super.checkDataAvialable(function():void
         {
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().techData];
      }
   }
}

