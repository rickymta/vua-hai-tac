package application.view
{
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import sourceManager.SourceManager;
   
   public class BattleSkinMediator extends Mediator
   {
      
      public static const NAME:String = "application.view.BattleSkinMediator";
      
      public function BattleSkinMediator()
      {
         super(NAME);
      }
      
      public function getSkinByName(param1:String) : UISkin
      {
         var _loc2_:UISkin = null;
         var _loc3_:Rectangle = null;
         var _loc4_:BitmapData = null;
         switch(param1)
         {
            case BattleSkinNames.TOOLTIP_RED_PROGRESS_BAR_PROGRESSSKIN:
               _loc4_ = SourceManager.instance.getBitmapDataByName("pro_red");
               _loc3_ = new Rectangle(3,3,1,1);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case BattleSkinNames.RED_PROGRESS_BAR_SMALL_PROGRESSSKIN:
               _loc2_ = UIManager.getUISkin("pro_red_small");
               break;
            case BattleSkinNames.BATTLE_PROGRESS_BG_SMALL_SKIN:
               _loc2_ = UIManager.getUISkin("pro_bg_small");
               break;
            case BattleSkinNames.TOOLTIP_ORANGE_PROGRESS_BAR_PROGRESSSKIN:
               _loc4_ = SourceManager.instance.getBitmapDataByName("pro_org");
               _loc3_ = new Rectangle(3,3,1,1);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case BattleSkinNames.BATTLE_PROGRESS_BG_SKIN:
               _loc4_ = SourceManager.instance.getBitmapDataByName("pro_bg_battle");
               _loc3_ = new Rectangle(10,5,10,1);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case BattleSkinNames.BATTLE_GRAY_PROGRESS_BAR_PROGRESSSKIN:
               _loc4_ = SourceManager.instance.getBitmapDataByName("pro_gray");
               _loc3_ = new Rectangle(3,3,1,1);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case BattleSkinNames.BATTLE_BLUE_PROGRESS_BAR_PROGRESSSKIN:
               _loc4_ = SourceManager.instance.getBitmapDataByName("pro_blue");
               _loc3_ = new Rectangle(3,3,1,1);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "batlleHeroHead":
               _loc4_ = SourceManager.instance.getBitmapDataByName("batlleHeroHead");
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case BattleSkinNames.BATTLE_FORMATION_NAME_BG_SKIN:
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_formationNameBG");
               _loc3_ = new Rectangle(7,5,8,5);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "battle_headimg_out":
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_headimg_out");
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "battle_headimg_over":
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_headimg_over");
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "battle_headimg_down":
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_headimg_down");
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "battle_text_BG":
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_text_BG");
               _loc3_ = new Rectangle(80,3,40,12);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "battle_result_bg":
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_result_bg");
               _loc3_ = new Rectangle(24,20,22,20);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "win_blank":
               _loc4_ = SourceManager.instance.getBitmapDataByName("win_blank");
               _loc3_ = new Rectangle(50,26,30,14);
               _loc2_ = new UISkin(_loc4_,_loc3_);
               break;
            case "battle_result_label_back":
               _loc4_ = SourceManager.instance.getBitmapDataByName("battle_result_label_back");
               _loc3_ = new Rectangle(5,10,11,1);
               _loc2_ = new UISkin(_loc4_,_loc3_);
         }
         return _loc2_;
      }
   }
}

