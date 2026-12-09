package game.modules.union.proxys
{
   import game.guildScience.GuildScienceManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class GuildInfoProxy extends Proxy
   {
      
      public static const NAME:String = "guildScience.mvc.proxy.GuildInfoProxy";
      
      public static const SCIENCE_GUILDLEVEL:int = 1;
      
      public static const SCIENCE_EXPERIENCE_LEVEL:int = 2;
      
      public static const SCIENCE_EXPLEVEL:int = 3;
      
      public static const SCIENCE_RESOURCE:int = 4;
      
      public static const SCIENCE_BANQUET_LEVEL:int = 5;
      
      private var guildData:GuildInfo;
      
      public function GuildInfoProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         this.guildData = new GuildInfo(param1);
      }
      
      public function getDefaultScience() : int
      {
         return this.guildData.default_tech;
      }
      
      public function set default_tech(param1:int) : void
      {
         this.guildData.default_tech = param1;
      }
      
      public function addDefaultTech(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case SCIENCE_BANQUET_LEVEL:
               this.addBanquetData(param2);
               break;
            case SCIENCE_EXPERIENCE_LEVEL:
               this.addExperienceData(param2);
               break;
            case SCIENCE_GUILDLEVEL:
               this.addGuildData(param2);
               break;
            case SCIENCE_RESOURCE:
               this.addResourceData(param2);
               break;
            case SCIENCE_EXPLEVEL:
               this.addExpData(param2);
         }
      }
      
      private function addBanquetData(param1:int) : void
      {
         var _loc2_:Number = this.getScienceValueByID(SCIENCE_BANQUET_LEVEL).maxValue;
         this.guildData.banquet_level += 1;
         this.guildData.reward_point -= _loc2_;
      }
      
      private function addExperienceData(param1:int) : void
      {
         var _loc2_:int = this.getScienceValueByID(SCIENCE_EXPERIENCE_LEVEL).maxValue;
         if(this.guildData.experience_data + param1 >= _loc2_)
         {
            this.guildData.experience_data = this.guildData.experience_data + param1 - _loc2_;
            this.guildData.experience_level += 1;
         }
         else
         {
            this.guildData.experience_data += param1;
         }
      }
      
      private function addGuildData(param1:int) : void
      {
         var _loc2_:int = this.getScienceValueByID(SCIENCE_GUILDLEVEL).maxValue;
         if(this.guildData.guild_data + param1 >= _loc2_)
         {
            this.guildData.guild_data = this.guildData.guild_data + param1 - _loc2_;
            this.guildData.guild_level += 1;
         }
         else
         {
            this.guildData.guild_data += param1;
         }
      }
      
      private function addResourceData(param1:int) : void
      {
         var _loc2_:int = this.getScienceValueByID(SCIENCE_RESOURCE).maxValue;
         if(this.guildData.resource_data + param1 >= _loc2_)
         {
            this.guildData.resource_data = this.guildData.resource_data + param1 - _loc2_;
            this.guildData.resource_level += 1;
         }
         else
         {
            this.guildData.resource_data += param1;
         }
      }
      
      private function addExpData(param1:int) : void
      {
         var _loc2_:int = this.getScienceValueByID(SCIENCE_EXPLEVEL).maxValue;
         if(this.guildData.exp_data + param1 >= _loc2_)
         {
            this.guildData.exp_data = this.guildData.exp_data + param1 - _loc2_;
            this.guildData.exp_level += 1;
         }
         else
         {
            this.guildData.exp_data += param1;
         }
      }
      
      public function getAllScience() : Array
      {
         return [new GuildScience(this.guildData.guild_level,this.guildData.guild_data,GuildScienceManager.instance.getScienceById(SCIENCE_GUILDLEVEL)),new GuildScience(this.guildData.exp_level,this.guildData.exp_data,GuildScienceManager.instance.getScienceById(SCIENCE_EXPLEVEL)),new GuildScience(this.guildData.experience_level,this.guildData.experience_data,GuildScienceManager.instance.getScienceById(SCIENCE_EXPERIENCE_LEVEL)),new GuildScience(this.guildData.banquet_level,this.guildData.banquet_data,GuildScienceManager.instance.getScienceById(SCIENCE_BANQUET_LEVEL)),new GuildScience(this.guildData.resource_level,this.guildData.resource_data,GuildScienceManager.instance.getScienceById(SCIENCE_RESOURCE))];
      }
      
      public function getScienceValueByID(param1:int) : GuildScience
      {
         switch(param1)
         {
            case SCIENCE_BANQUET_LEVEL:
               return new GuildScience(this.guildData.banquet_level,this.guildData.banquet_data,GuildScienceManager.instance.getScienceById(SCIENCE_BANQUET_LEVEL));
            case SCIENCE_EXPERIENCE_LEVEL:
               return new GuildScience(this.guildData.experience_level,this.guildData.experience_data,GuildScienceManager.instance.getScienceById(SCIENCE_EXPERIENCE_LEVEL));
            case SCIENCE_GUILDLEVEL:
               return new GuildScience(this.guildData.guild_level,this.guildData.guild_data,GuildScienceManager.instance.getScienceById(SCIENCE_GUILDLEVEL));
            case SCIENCE_EXPLEVEL:
               return new GuildScience(this.guildData.exp_level,this.guildData.exp_data,GuildScienceManager.instance.getScienceById(SCIENCE_EXPLEVEL));
            case SCIENCE_RESOURCE:
               return new GuildScience(this.guildData.resource_level,this.guildData.resource_data,GuildScienceManager.instance.getScienceById(SCIENCE_RESOURCE));
            default:
               throw new Error("不存在该科技" + param1);
         }
      }
      
      public function getRewardPoint() : Number
      {
         return this.guildData.reward_point;
      }
   }
}

import util.time.TimeManager;

class GuildInfo
{
   
   private var _guild_id:int;
   
   private var _last_banquet_time:int;
   
   private var _default_tech:int;
   
   private var _guild_level:int;
   
   private var _guild_data:int;
   
   private var _experience_level:int;
   
   private var _experience_data:int;
   
   private var _exp_level:int;
   
   private var _exp_data:int;
   
   private var _banquet_level:int;
   
   private var _banquet_data:int;
   
   private var _reward_point:Number;
   
   private var _resource_level:int;
   
   private var _resource_data:int;
   
   public function GuildInfo(param1:Object)
   {
      var _loc2_:* = undefined;
      super();
      for(_loc2_ in param1)
      {
         if(this.hasOwnProperty(_loc2_))
         {
            this["_" + _loc2_] = param1[_loc2_];
         }
      }
   }
   
   public function set guild_id(param1:int) : void
   {
      this._guild_id = param1;
   }
   
   public function set last_banquet_time(param1:int) : void
   {
      var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
      this._last_banquet_time = _loc2_.time / 1000;
   }
   
   public function set guild_level(param1:int) : void
   {
      this._guild_level = param1;
   }
   
   public function set guild_data(param1:int) : void
   {
      this._guild_data = param1;
   }
   
   public function set experience_level(param1:int) : void
   {
      this._experience_level = param1;
   }
   
   public function set experience_data(param1:int) : void
   {
      this._experience_data = param1;
   }
   
   public function set banquet_level(param1:int) : void
   {
      this._banquet_level = param1;
   }
   
   public function set banquet_data(param1:int) : void
   {
      this._banquet_data = param1;
   }
   
   public function set reward_point(param1:Number) : void
   {
      this._reward_point = param1;
   }
   
   public function set resource_level(param1:int) : void
   {
      this._resource_level = param1;
   }
   
   public function set resource_data(param1:int) : void
   {
      this._resource_data = param1;
   }
   
   public function get exp_level() : int
   {
      return this._exp_level;
   }
   
   public function set exp_level(param1:int) : void
   {
      this._exp_level = param1;
   }
   
   public function get exp_data() : int
   {
      return this._exp_data;
   }
   
   public function set exp_data(param1:int) : void
   {
      this._exp_data = param1;
   }
   
   public function get resource_level() : int
   {
      return this._resource_level;
   }
   
   public function get resource_data() : int
   {
      return this._resource_data;
   }
   
   public function get guild_id() : int
   {
      return this._guild_id;
   }
   
   public function get last_banquet_time() : int
   {
      return this._last_banquet_time;
   }
   
   public function get default_tech() : int
   {
      return this._default_tech;
   }
   
   public function set default_tech(param1:int) : void
   {
      this._default_tech = param1;
   }
   
   public function get guild_level() : int
   {
      return this._guild_level;
   }
   
   public function get guild_data() : int
   {
      return this._guild_data;
   }
   
   public function get experience_level() : int
   {
      return this._experience_level;
   }
   
   public function get experience_data() : int
   {
      return this._experience_data;
   }
   
   public function get banquet_level() : int
   {
      return this._banquet_level;
   }
   
   public function get reward_point() : Number
   {
      return this._reward_point;
   }
   
   public function get banquet_data() : int
   {
      return this._banquet_data;
   }
}
