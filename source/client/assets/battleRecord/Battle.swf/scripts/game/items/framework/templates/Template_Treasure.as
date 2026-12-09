package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   
   public class Template_Treasure extends AbstractItemTemplate implements ITreasureInterface, IBasicInterface
   {
      
      public function Template_Treasure()
      {
         super();
      }
      
      public function get type() : int
      {
         return _xml.@type;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get lvLimit() : int
      {
         return _xml.@lvLimit;
      }
      
      public function get jobLimit() : int
      {
         return _xml.@jobLimit;
      }
      
      public function get baseLife() : int
      {
         return _xml.@baseLife;
      }
      
      public function get basePhyAtt() : int
      {
         return _xml.@basePhyAtt;
      }
      
      public function get baseKilAtt() : int
      {
         return _xml.@baseKilAtt;
      }
      
      public function get baseMagAtt() : int
      {
         return _xml.@baseMagAtt;
      }
      
      public function get basePhyDef() : int
      {
         return _xml.@basePhyDef;
      }
      
      public function get baseKilDef() : int
      {
         return _xml.@baseKilDef;
      }
      
      public function get baseMagDef() : int
      {
         return _xml.@baseMagDef;
      }
      
      public function get lifePL() : int
      {
         return _xml.@lifePL;
      }
      
      public function get phyAttPL() : int
      {
         return _xml.@phyAttPL;
      }
      
      public function get kilAttPL() : int
      {
         return _xml.@kilAttPL;
      }
      
      public function get magAttPL() : int
      {
         return _xml.@magAttPL;
      }
      
      public function get phyDefPL() : int
      {
         return _xml.@phyDefPL;
      }
      
      public function get kilDefPL() : int
      {
         return _xml.@kilDefPL;
      }
      
      public function get magDefPL() : int
      {
         return _xml.@magDefPL;
      }
      
      public function get equip_needRebirthNum() : int
      {
         return _xml.@equip_needRebirthNum;
      }
      
      public function get noun_score() : int
      {
         return _xml.@noun_score;
      }
      
      public function get noun_scoreUp() : int
      {
         return _xml.@noun_scoreUp;
      }
      
      public function get max_sealLayer() : int
      {
         return _xml.@max_sealLayer;
      }
      
      public function get openSealNeedReinforce_lv() : Array
      {
         return String(_xml.@openSealNeedReinforce_lv).split(",");
      }
      
      public function get smithLayer() : Array
      {
         return String(_xml.@smithLayer).split(",");
      }
      
      public function get wakeNeedSealOpenNum() : Array
      {
         var _loc1_:String = String(_xml.@wakeNeedSealOpenNum);
         if(_loc1_ == "")
         {
            return [];
         }
         return _loc1_.split("|");
      }
      
      public function get wakeProperties() : Array
      {
         var _loc1_:String = String(_xml.@wakeProperties);
         if(_loc1_ == "")
         {
            return [];
         }
         return _loc1_.split("|");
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
         return String(_xml.@name);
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
      
      public function get goldSmithCost() : Array
      {
         return String(_xml.@goldSmithCost).split(",");
      }
      
      public function get energySmithCost() : Array
      {
         return String(_xml.@energySmithCost).split(",");
      }
      
      public function get itemSmithCost() : Array
      {
         return String(_xml.@itemSmithCost).split(",");
      }
      
      public function get strengthProperty() : Array
      {
         return String(_xml.@strengthProperty).split(",");
      }
      
      public function get strengthSpace() : int
      {
         return int(_xml.@strengthSpace);
      }
      
      public function get layerStarMax() : Array
      {
         return String(_xml.@layerStarMax).split(",");
      }
      
      public function get canSplit() : Boolean
      {
         return Boolean(int(_xml.@canSplit));
      }
      
      public function get yueli() : int
      {
         return int(_xml.@yueli);
      }
      
      public function get base_splitValue() : int
      {
         return int(int(_xml.@base_splitValue));
      }
      
      public function get base_sealValue() : int
      {
         return int(_xml.@base_sealValue);
      }
      
      public function get split_rate() : int
      {
         return int(int(_xml.@split_rate));
      }
      
      public function get seal_rate() : int
      {
         return int(_xml.@seal_rate);
      }
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get viewProperties() : Array
      {
         return String(_xml.@viewProperties).split(",");
      }
      
      public function get suit_id() : int
      {
         return int(_xml.@suits);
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

