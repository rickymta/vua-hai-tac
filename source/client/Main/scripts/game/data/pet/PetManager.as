package game.data.pet
{
   import game.manager.XmlManager;
   
   public class PetManager
   {
      
      private static var _instance:PetManager;
      
      private var data:XML;
      
      public function PetManager()
      {
         super();
         this.data = XmlManager.pet;
      }
      
      public static function get instance() : PetManager
      {
         _instance = _instance || new PetManager();
         return _instance;
      }
      
      public function getPetDataByTempID(param1:String) : PetData
      {
         var pet:PetData = null;
         var tid:String = param1;
         pet = new PetData(this.data.children().(@id == tid)[0]);
         return pet;
      }
      
      public function getPetBaseData(param1:String) : XML
      {
         var tid:String = param1;
         return this.data.children().(@id == tid)[0];
      }
   }
}

