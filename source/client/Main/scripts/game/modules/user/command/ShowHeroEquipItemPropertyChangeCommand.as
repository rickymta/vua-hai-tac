package game.modules.user.command
{
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.tech.AffixType;
   import game.modules.user.mediator.HeroPropertyOfFriendsPanelMediator;
   import game.modules.user.model.ShowPropertiesChangeData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ShowHeroEquipItemPropertyChangeCommand extends SimpleCommand
   {
      
      private static const FONT_NAME1:String = "宋体";
      
      private static const FONT_NAME2:String = "Verdana";
      
      private static const FONT_COLOR1:uint = 65280;
      
      private static const FONT_COLOR2:uint = 65280;
      
      public function ShowHeroEquipItemPropertyChangeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ShowPropertiesChangeData = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:HeroPropertyOfFriendsPanelMediator = null;
         var _loc10_:Point = null;
         switch(param1.getName())
         {
            case NoticeConst.HERO_SHOW_EQUIP_ITEM_PROPERTY_CHANGE_ANIMATION:
               if(param1.getBody() is ShowPropertiesChangeData)
               {
                  _loc2_ = param1.getBody() as ShowPropertiesChangeData;
                  _loc3_ = _loc2_.changeList;
               }
               else
               {
                  _loc3_ = param1.getBody() as Array;
               }
               if(!_loc3_ || _loc3_.length == 0)
               {
                  return;
               }
               _loc4_ = "";
               _loc5_ = int(_loc3_.length);
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = this.getTypeName(_loc3_[_loc6_].name);
                  _loc8_ = this.getString(_loc3_[_loc6_].value);
                  _loc4_ += HTMLForTextField.getFontTag(_loc7_ + ": ",16759090,16,"宋体") + _loc8_ + "\n";
                  _loc6_++;
               }
               if(Boolean(_loc2_) && _loc2_.positionType == ShowPropertiesChangeData.TYPE_HERO_EQUIP)
               {
                  _loc9_ = AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator;
                  if(_loc9_)
                  {
                     _loc10_ = _loc9_.currentHeroStandGlobalPosition;
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc4_,
                        "textFormat":new TextFormat("宋体",16,0,false),
                        "point":_loc10_
                     });
                  }
                  else
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc4_,
                        "textFormat":new TextFormat("宋体",16,0,false)
                     });
                  }
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc4_,
                     "textFormat":new TextFormat("宋体",16,0,false)
                  });
               }
         }
      }
      
      private function getTypeName(param1:uint) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case AffixType.type1:
               _loc2_ = Globalization.getString("hero.96");
               break;
            case AffixType.type7:
               _loc2_ = Globalization.getString("trainHero.12");
               break;
            case AffixType.type10:
               _loc2_ = Globalization.getString("trainHero.15");
               break;
            case AffixType.type8:
               _loc2_ = Globalization.getString("trainHero.13");
               break;
            case AffixType.type11:
               _loc2_ = Globalization.getString("trainHero.16");
               break;
            case AffixType.type6:
               _loc2_ = Globalization.getString("trainHero.11");
               break;
            case AffixType.type9:
               _loc2_ = Globalization.getString("trainHero.14");
               break;
            case AffixType.type17:
               _loc2_ = Globalization.getString("hero.177");
               break;
            case AffixType.type18:
               _loc2_ = Globalization.getString("hero.178");
               break;
            case AffixType.type19:
               _loc2_ = Globalization.getString("hero.179");
               break;
            case AffixType.type20:
               _loc2_ = Globalization.getString("hero.180");
               break;
            case AffixType.type21:
               _loc2_ = Globalization.getString("hero.181");
               break;
            case AffixType.type22:
               _loc2_ = Globalization.getString("hero.182");
               break;
            case AffixType.type23:
               _loc2_ = Globalization.getString("hero.183");
               break;
            case AffixType.type24:
               _loc2_ = Globalization.getString("hero.184");
               break;
            default:
               _loc2_ = "";
         }
         return _loc2_;
      }
      
      private function getString(param1:int) : String
      {
         var _loc2_:String = "";
         if(param1 > 0)
         {
            _loc2_ = "+" + param1;
            _loc2_ = HTMLForTextField.getFontTag(_loc2_,65280,16,"Verdana");
         }
         else
         {
            _loc2_ = param1.toString();
            _loc2_ = HTMLForTextField.getFontTag(_loc2_,16724787,16,"Verdana");
         }
         return _loc2_;
      }
   }
}

