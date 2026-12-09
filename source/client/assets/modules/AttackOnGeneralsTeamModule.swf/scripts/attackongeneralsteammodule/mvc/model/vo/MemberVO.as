package attackongeneralsteammodule.mvc.model.vo
{
   import game.data.group.HeroDetailData;
   
   public class MemberVO
   {
      
      public var id:int;
      
      public var name:String;
      
      public var linkName:String;
      
      public var isSelf:Boolean;
      
      public var level:String;
      
      public var fightForce:String;
      
      public var type:int;
      
      public var up:Boolean;
      
      public var down:Boolean;
      
      public var heros:Vector.<HeroDetailData>;
      
      public function MemberVO()
      {
         super();
      }
   }
}

