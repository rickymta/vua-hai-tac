package mmo.ui.control.slot
{
   import game.data.group.HeroData;
   
   public class PersonSlotItem
   {
      
      public var type:String;
      
      public var hero:HeroData;
      
      public function PersonSlotItem(param1:String, param2:HeroData)
      {
         super();
         this.type = param1;
         this.hero = param2;
      }
   }
}

