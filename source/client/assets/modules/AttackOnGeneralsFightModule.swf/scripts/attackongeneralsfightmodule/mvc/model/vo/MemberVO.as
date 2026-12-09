package attackongeneralsfightmodule.mvc.model.vo
{
   import flash.utils.Dictionary;
   
   public class MemberVO
   {
      
      public var id:int;
      
      public var name:String;
      
      public var nameColor:Object;
      
      public var level:String;
      
      public var killNum:uint;
      
      public var score:uint;
      
      public var squadFormation:Object;
      
      public var squadFormationDetail:Dictionary;
      
      public var squadHerosName:Dictionary;
      
      public function MemberVO()
      {
         super();
      }
   }
}

