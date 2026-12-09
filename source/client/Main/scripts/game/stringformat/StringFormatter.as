package game.stringformat
{
   import game.stringformat.strategy.AbstractStringFormatStrategy;
   import game.stringformat.strategy.EquipSuitList;
   import game.stringformat.strategy.FruitFine_propertyListFormatStrategy;
   import game.stringformat.strategy.FruitSecret_propertyListFormatStrategy;
   import game.stringformat.strategy.GemPrintInfoList;
   import game.stringformat.strategy.GemSealInfoList;
   import game.stringformat.strategy.PartnerDressSecret_propertyListFormatStrategy;
   import game.stringformat.strategy.RefreshAbilityListFormatStrategy;
   import game.stringformat.strategy.RefreshBodyListFormatStrategy;
   import game.stringformat.strategy.RefreshGemFormatStrategy;
   import game.stringformat.strategy.RefreshGemListFormatStrategy;
   import game.stringformat.strategy.RefreshGemNameListFormatStrategy;
   import game.stringformat.strategy.RefreshGetItemListFormatStrategy;
   import game.stringformat.strategy.RefreshGildListFormatStrategy;
   import game.stringformat.strategy.RefreshPotentialAddtionListFormatStrategy;
   import game.stringformat.strategy.RefreshPotentialFormatStrategy;
   import game.stringformat.strategy.RefreshPotentialListFormatStrategy;
   import game.stringformat.strategy.TreasureSealInfoList;
   import game.stringformat.strategy.TreasureSuitList;
   import game.stringformat.strategy.TreasureWakeInfoList;
   
   public final class StringFormatter
   {
      
      public static const MODE_REFRESH_POTENTIAL:int = 1;
      
      public static const MODE_REFRESH_POTENTIAL_LIST:int = 2;
      
      public static const MODE_REFRESH_POTENTIAL_ADDTION_LIST:int = 3;
      
      public static const MODE_REFRESH_BODY_LIST:int = 5;
      
      public static const MODE_REFRESH_GEM_TITLE:int = 6;
      
      public static const MODE_REFRESH_GEM_LIST:int = 7;
      
      public static const MODE_REFRESH_GIFT_ITEMLIST:int = 8;
      
      public static const MODE_REFRESH_ABILITYLIST:int = 9;
      
      public static const MODE_REFRESH_GEMNAME_LIST:int = 10;
      
      public static const MODE_TREASURE_SEAL_LIST:int = 11;
      
      public static const MODE_TREASURE_WAKE_LIST:int = 12;
      
      public static const MODE_EQUIPMENT_GILD_LIST:int = 13;
      
      public static const MODE_TREASURE_SUIT_LIST:int = 14;
      
      public static const MODE_GEM_PRINT_LIST:int = 15;
      
      public static const MODE_EQUIP_SUIT_LIST:int = 16;
      
      public static const MODE_GEM_SEAL_LIST:int = 17;
      
      public static const MODE_FRUITFINE_PROPERTY:int = 18;
      
      public static const MODE_FRUITFINE_WAKE_LIST:int = 19;
      
      public static const MODE_PARTNERDRESS_WAKE_LIST:int = 20;
      
      public static const MODE_4:int = 4;
      
      public function StringFormatter()
      {
         super();
      }
      
      public static function format(param1:*, param2:int) : String
      {
         return getFormattingStrategy(param2).format(param1);
      }
      
      private static function getFormattingStrategy(param1:int) : AbstractStringFormatStrategy
      {
         switch(param1)
         {
            case MODE_REFRESH_POTENTIAL:
               return new RefreshPotentialFormatStrategy();
            case MODE_REFRESH_POTENTIAL_LIST:
               return new RefreshPotentialListFormatStrategy();
            case MODE_REFRESH_POTENTIAL_ADDTION_LIST:
               return new RefreshPotentialAddtionListFormatStrategy();
            case MODE_REFRESH_BODY_LIST:
               return new RefreshBodyListFormatStrategy();
            case MODE_REFRESH_GEM_TITLE:
               return new RefreshGemFormatStrategy();
            case MODE_REFRESH_GEM_LIST:
               return new RefreshGemListFormatStrategy();
            case MODE_REFRESH_GIFT_ITEMLIST:
               return new RefreshGetItemListFormatStrategy();
            case MODE_REFRESH_ABILITYLIST:
               return new RefreshAbilityListFormatStrategy();
            case MODE_REFRESH_GEMNAME_LIST:
               return new RefreshGemNameListFormatStrategy();
            case MODE_TREASURE_SEAL_LIST:
               return new TreasureSealInfoList();
            case MODE_TREASURE_WAKE_LIST:
               return new TreasureWakeInfoList();
            case MODE_EQUIPMENT_GILD_LIST:
               return new RefreshGildListFormatStrategy();
            case MODE_TREASURE_SUIT_LIST:
               return new TreasureSuitList();
            case MODE_GEM_PRINT_LIST:
               return new GemPrintInfoList();
            case MODE_EQUIP_SUIT_LIST:
               return new EquipSuitList();
            case MODE_GEM_SEAL_LIST:
               return new GemSealInfoList();
            case MODE_FRUITFINE_PROPERTY:
               return new FruitFine_propertyListFormatStrategy();
            case MODE_FRUITFINE_WAKE_LIST:
               return new FruitSecret_propertyListFormatStrategy();
            case MODE_PARTNERDRESS_WAKE_LIST:
               return new PartnerDressSecret_propertyListFormatStrategy();
            default:
               throw new Error("错误的类型");
         }
      }
   }
}

