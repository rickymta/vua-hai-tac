package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IGemInterface;
   
   public class Template_Gem extends AbstractItemTemplate implements IGemInterface, IBasicInterface
   {
      
      public function Template_Gem()
      {
         super();
      }
      
      public function get targetType() : Array
      {
         return String(_xml.@targetType).split(",");
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get numProperties() : int
      {
         return _xml.@numProperties;
      }
      
      public function get property1() : int
      {
         return _xml.@property1;
      }
      
      public function get value1() : int
      {
         return _xml.@value1;
      }
      
      public function get property2() : int
      {
         return _xml.@property2;
      }
      
      public function get value2() : int
      {
         return _xml.@value2;
      }
      
      public function get property3() : int
      {
         return _xml.@property3;
      }
      
      public function get value3() : int
      {
         return _xml.@value3;
      }
      
      public function get costBely() : int
      {
         return _xml.@costBely;
      }
      
      public function get costGold() : int
      {
         return _xml.@costGold;
      }
      
      public function get splitCostGold() : int
      {
         return _xml.@splitCostGold;
      }
      
      public function get splitCostBely() : int
      {
         return _xml.@splitCostBely;
      }
      
      public function get maxLevel() : int
      {
         return _xml.@maxLevel;
      }
      
      public function get baseValue() : int
      {
         return _xml.@baseValue;
      }
      
      public function get upgradeID() : int
      {
         return _xml.@upgradeID;
      }
      
      public function get property1_grow() : int
      {
         return _xml.@property1_grow;
      }
      
      public function get property2_grow() : int
      {
         return _xml.@property2_grow;
      }
      
      public function get property3_grow() : int
      {
         return _xml.@property3_grow;
      }
      
      public function get stone_png() : String
      {
         return _xml.@stone_png;
      }
      
      public function get itemClass() : int
      {
         return _xml.@itemClass;
      }
      
      public function get id() : int
      {
         return _xml.@id;
      }
      
      public function get name() : String
      {
         return _xml.@name;
      }
      
      public function get info() : String
      {
         return _xml.@info;
      }
      
      public function get itemSmall() : String
      {
         return _xml.@itemSmall;
      }
      
      public function get itemBig() : String
      {
         return _xml.@itemBig;
      }
      
      public function get quality() : int
      {
         return _xml.@quality;
      }
      
      public function get sellable() : int
      {
         return _xml.@sellable;
      }
      
      public function get sellType() : int
      {
         return _xml.@sellType;
      }
      
      public function get sellNum() : int
      {
         return _xml.@sellNum;
      }
      
      public function get maxStacking() : int
      {
         return _xml.@maxStacking;
      }
      
      public function get canDestroy() : int
      {
         return _xml.@canDestroy;
      }
      
      public function get smallSmallitem() : String
      {
         return _xml.@smallSmallitem;
      }
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get imprintLevel() : String
      {
         return String(_xml.@imprintLevel);
      }
      
      public function get qualityId() : Array
      {
         return String(_xml.@qualityId).split("|");
      }
      
      public function get imprintcost() : Array
      {
         return String(_xml.@imprintcost).split("|");
      }
      
      public function get succinct() : Array
      {
         return String(_xml.@succinct).split(",");
      }
      
      public function get succinctCost() : Array
      {
         return String(_xml.@succinctCost).split("|");
      }
      
      public function get goldtCost() : Array
      {
         return String(_xml.@goldtCost).split("|");
      }
      
      public function get pillExp() : int
      {
         return _xml.@pillExp;
      }
      
      public function get allblueDonateScore() : int
      {
         return _xml.@allblueDonateScore;
      }
      
      public function get guildContributions() : int
      {
         return _xml.@guild_contributions;
      }
      
      public function get guildExp() : int
      {
         return _xml.@guild_exp;
      }
      
      public function get goldSmithCost() : Array
      {
         return String(_xml.@goldSmithCost).split(",");
      }
      
      public function get creamSmithCost() : Array
      {
         return String(_xml.@essenceSmithCost).split(",");
      }
      
      public function get itemSmithCost() : Array
      {
         return String(_xml.@itemSmithCost).split(",");
      }
      
      public function get layerStarMax() : Array
      {
         return String(_xml.@layerStarMax).split(",");
      }
      
      public function get openSealNeedReinforce_lv() : Array
      {
         return String(_xml.@openMysteNeedReinforce_lv).split(",");
      }
      
      public function get max_sealLayer() : int
      {
         return _xml.@max_mistLayer;
      }
      
      public function get viewProperties() : Array
      {
         return String(_xml.@viewProperties).split(",");
      }
      
      public function get Can_Composite() : int
      {
         return _xml.@Can_Composite;
      }
      
      public function get isFuse() : int
      {
         return _xml.@isFuse;
      }
   }
}

