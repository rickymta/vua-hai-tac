package game.data.formation
{
   import flash.utils.Dictionary;
   
   public class FormationCostData
   {
      
      private var instanceMap:Dictionary;
      
      public function FormationCostData(param1:XMLList)
      {
         super();
         this.instanceMap = new Dictionary();
         var _loc2_:int = 0;
         while(_loc2_ < param1.attributes().length())
         {
            if(param1.attribute("data_" + _loc2_)[0])
            {
               this.instanceMap[_loc2_] = param1.attribute("data_" + _loc2_);
            }
            _loc2_++;
         }
      }
      
      public function getNeedUserLevelByFormationLv(param1:int) : int
      {
         if(this.instanceMap[param1])
         {
            return this.instanceMap[param1].split(",")[0];
         }
         return 0;
      }
      
      public function getNeedGameMoneyByFormationLv(param1:int) : int
      {
         if(this.instanceMap[param1])
         {
            return this.instanceMap[param1].split(",")[1];
         }
         return 0;
      }
      
      public function getNeedExperenceByFormationLv(param1:int) : int
      {
         if(this.instanceMap[param1])
         {
            return this.instanceMap[param1].split(",")[2];
         }
         return -1;
      }
      
      public function getNeedFoodByFormationLv(param1:int) : int
      {
         if(this.instanceMap[param1])
         {
            return this.instanceMap[param1].split(",")[3];
         }
         return 0;
      }
      
      public function getNeedGoldByFormationLv(param1:int) : int
      {
         if(this.instanceMap[param1])
         {
            return this.instanceMap[param1].split(",")[4];
         }
         return 0;
      }
   }
}

