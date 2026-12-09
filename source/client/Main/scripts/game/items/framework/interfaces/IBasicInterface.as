package game.items.framework.interfaces
{
   public interface IBasicInterface
   {
      
      function get itemClass() : int;
      
      function get id() : int;
      
      function get name() : String;
      
      function get info() : String;
      
      function get itemSmall() : String;
      
      function get itemBig() : String;
      
      function get smallSmallitem() : String;
      
      function get quality() : int;
      
      function get sellable() : int;
      
      function get sellType() : int;
      
      function get sellNum() : int;
      
      function get maxStacking() : int;
      
      function get canDestroy() : int;
      
      function get daimonappleDonation() : int;
      
      function get addPeakFightDonate() : int;
      
      function get addPeakFightHonor() : int;
      
      function get pillExp() : int;
      
      function get allblueDonateScore() : int;
      
      function get guildContributions() : int;
      
      function get guildExp() : int;
      
      function get Can_Composite() : int;
      
      function get isFuse() : int;
   }
}

