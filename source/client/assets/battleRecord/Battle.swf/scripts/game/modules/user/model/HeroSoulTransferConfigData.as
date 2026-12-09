package game.modules.user.model
{
   public class HeroSoulTransferConfigData
   {
      
      private static const TAG_ID:String = "id";
      
      private static const TAG_NEEDHEROTID:String = "needHeroTid";
      
      private static const TAG_NEEDHEROREBIRTH:String = "needHeroRebirth";
      
      private static const TAG_NEEDHEROLEVEL:String = "needHeroLevel";
      
      private static const TAG_NEEDHEROPRECIOUSELEVEL:String = "needHeroPreciouseLevel";
      
      private static const TAG_AFTERTRANSFERTID:String = "afterTransferTid";
      
      private static const TAG_COSTBELY:String = "costBely";
      
      private static const TAG_COSTYUELI:String = "costYueLi";
      
      private static const TAG_COSTSOUL:String = "costSoul";
      
      private static const TAG_SOULTYPE:String = "soulType";
      
      private static const TAG_NEEDPASTCOPYID:String = "needPastCopyid";
      
      private static const TAG_SUCCESSWORDS:String = "successWords";
      
      private static const TAG_PRENEEDHEROID:String = "preNeedHeroid";
      
      private static const TAG_LEVEL:String = "level";
      
      public static const SOUL_ICON_TYPE_VIOLET:int = 2;
      
      public static const SOUL_ICON_TYPE_BLUE:int = 1;
      
      public var needHeroRebirth:uint;
      
      public var needHeroTid:uint;
      
      public var needHeroLevel:uint;
      
      public var needHeroPreciouseLevel:uint;
      
      public var afterTransferTid:uint;
      
      public var costBely:uint;
      
      public var costYueLi:uint;
      
      public var costSoul:uint;
      
      public var soulType:uint;
      
      public var needPastCopyid:int;
      
      public var successWords:String;
      
      public var preNeedHeroid:int;
      
      public var levelOfPage:int;
      
      private var _pre:HeroSoulTransferConfigData;
      
      private var _after:HeroSoulTransferConfigData;
      
      public var transfered:Boolean;
      
      public var recritedHero:Boolean;
      
      public var inTeam:Boolean;
      
      public function HeroSoulTransferConfigData()
      {
         super();
      }
      
      public function refresh(param1:XML) : void
      {
         if(param1)
         {
            this.needHeroTid = uint(param1["@" + TAG_NEEDHEROTID]);
            this.needHeroRebirth = uint(param1["@" + TAG_NEEDHEROREBIRTH]);
            this.needHeroLevel = uint(param1["@" + TAG_NEEDHEROLEVEL]);
            this.needHeroPreciouseLevel = uint(param1["@" + TAG_NEEDHEROPRECIOUSELEVEL]);
            this.afterTransferTid = uint(param1["@" + TAG_AFTERTRANSFERTID]);
            this.costBely = uint(param1["@" + TAG_COSTBELY]);
            this.costYueLi = uint(param1["@" + TAG_COSTYUELI]);
            this.costSoul = uint(param1["@" + TAG_COSTSOUL]);
            this.soulType = uint(param1["@" + TAG_SOULTYPE]);
            this.needPastCopyid = uint(param1["@" + TAG_NEEDPASTCOPYID]);
            this.successWords = String(param1["@" + TAG_SUCCESSWORDS]);
            this.preNeedHeroid = int(param1["@" + TAG_PRENEEDHEROID]);
            this.levelOfPage = int(param1["@" + TAG_LEVEL]);
            if(this.levelOfPage < 1)
            {
               this.levelOfPage = 1;
            }
         }
      }
      
      public function get pre() : HeroSoulTransferConfigData
      {
         return this._pre;
      }
      
      public function set pre(param1:HeroSoulTransferConfigData) : void
      {
         this._pre = param1;
      }
      
      public function get after() : HeroSoulTransferConfigData
      {
         return this._after;
      }
      
      public function set after(param1:HeroSoulTransferConfigData) : void
      {
         this._after = param1;
      }
      
      public function reset() : void
      {
         this._after = null;
         this._pre = null;
      }
   }
}

