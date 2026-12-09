package blacksmith.xmlParser
{
   import game.manager.XmlManager;
   
   public class PotentialityManager
   {
      
      private static var _instance:PotentialityManager;
      
      public function PotentialityManager()
      {
         super();
      }
      
      public static function getInstance() : PotentialityManager
      {
         _instance = _instance || new PotentialityManager();
         return _instance;
      }
      
      public function getPotentialityMaxValue(param1:int, param2:int, param3:int) : int
      {
         var potentiality:XML = null;
         var obj:XMLList = null;
         var gradeValue:int = 0;
         var maxNum:int = 0;
         var typeValue:int = 0;
         var i:int = 0;
         var id:int = param1;
         var grade:int = param2;
         var type:int = param3;
         potentiality = XmlManager.getXml("potentiality");
         obj = potentiality.children().(@id == id);
         gradeValue = int(obj.attribute("gradeValue_" + grade));
         maxNum = int(obj.@max_num);
         i = 1;
         while(i <= maxNum)
         {
            if(int(obj.attribute("type" + i)) == type)
            {
               typeValue = int(obj.attribute("value" + i));
            }
            i++;
         }
         return Math.floor(gradeValue / typeValue);
      }
      
      public function hasPotentialityByID(param1:int, param2:int) : Boolean
      {
         var potentiality:XML = null;
         var obj:XMLList = null;
         var maxNum:int = 0;
         var i:int = 0;
         var randomId:int = param1;
         var potentId:int = param2;
         potentiality = XmlManager.getXml("potentiality");
         obj = potentiality.children().(@id == randomId);
         maxNum = int(obj.@max_num);
         i = 1;
         while(i <= maxNum)
         {
            if(int(obj.attribute("type" + i)) == potentId)
            {
               return true;
            }
            i++;
         }
         return false;
      }
   }
}

