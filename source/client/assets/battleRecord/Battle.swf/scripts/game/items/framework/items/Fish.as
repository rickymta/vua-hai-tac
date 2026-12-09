package game.items.framework.items
{
   import game.items.framework.templates.Template_Fish;
   
   public class Fish extends Item
   {
      
      public static const FISH_FEED:int = 0;
      
      public static const FISH_REINFORCE:int = 1;
      
      public function Fish(param1:*)
      {
         super(param1);
      }
      
      public function get type() : int
      {
         return Template_Fish(this.template).type;
      }
      
      public function getFishNum() : int
      {
         return Template_Fish(this.template).getNum;
      }
      
      public function getFishRipidNeedTime() : int
      {
         return Template_Fish(this.template).ripeTime;
      }
      
      public function getFishGrowBaseValue() : int
      {
         return Template_Fish(this.template).feedGetValue;
      }
      
      public function feedPetGetBelly() : int
      {
         return Template_Fish(this.template).feedGetBelly;
      }
   }
}

