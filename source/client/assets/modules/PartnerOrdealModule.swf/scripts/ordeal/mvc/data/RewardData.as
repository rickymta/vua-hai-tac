package ordeal.mvc.data
{
   import flash.utils.Dictionary;
   import game.manager.XmlManager;
   
   public class RewardData
   {
      
      public var list:Dictionary;
      
      public var bellyNum:Number;
      
      public var trialNum:int;
      
      public var index:int;
      
      public var id:String;
      
      public function RewardData(param1:String)
      {
         super();
         this.resolveList(param1);
      }
      
      private function resolveList(param1:String) : void
      {
         var arr:Array = null;
         var idStr:String = null;
         var xml:XML = null;
         var rewards:Array = null;
         var i:int = 0;
         var items:Array = null;
         var data:String = param1;
         this.list = new Dictionary();
         arr = data.split("|");
         this.index = int(arr[0]);
         idStr = arr[1];
         this.id = idStr;
         xml = XmlManager.pertner_reward.mountain_second_reward.(@id == idStr)[0];
         this.bellyNum = int(xml.@bellyNum);
         this.trialNum = int(xml.@trialNum);
         rewards = String(xml.@itemIds).split(",");
         i = 0;
         while(i < rewards.length)
         {
            items = rewards[i].split("|");
            this.list[items[0]] = items[1];
            i++;
         }
      }
   }
}

