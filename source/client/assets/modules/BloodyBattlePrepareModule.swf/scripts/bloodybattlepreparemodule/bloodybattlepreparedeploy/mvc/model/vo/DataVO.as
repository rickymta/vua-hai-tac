package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.vo
{
   import bloodybattlepreparemodule.vo.TeamVO;
   import flash.utils.Dictionary;
   import game.data.group.HeroDetailData;
   
   public class DataVO
   {
      
      public var team:TeamVO;
      
      public var myReadyHeros:Vector.<HeroDetailData>;
      
      public var myReadyHerosHid:Array;
      
      public var formationHero:Dictionary;
      
      public var formationHids:Array;
      
      public var inFormation:Boolean;
      
      public var isLeader:Boolean;
      
      public var needHeroMin:int;
      
      public function DataVO()
      {
         super();
      }
   }
}

