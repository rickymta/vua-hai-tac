package game.modules.guide.mediators
{
   import flash.utils.Dictionary;
   import game.modules.guide.view.GuideArrow;
   import game.modules.guide.view.GuideGirlTips;
   import game.modules.guide.view.GuideImageWin;
   import game.modules.guide.view.GuideNewHero;
   import game.modules.guide.view.GuideUsePetEgg;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class GuideMediator extends Mediator
   {
      
      public static const NAME:String = "GuideMediator";
      
      private var moduel:Dictionary = new Dictionary();
      
      public function GuideMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.GUIDE_OPENWINDOW,NoticeConst.GUIDE_GIRLTIPS,NoticeConst.GUIDE_ARROW,NoticeConst.GUIDE_NEW_HERO,NoticeConst.GUIDE_REMOVEBYMODULE,NoticeConst.GUIDE_USE_PETEGG];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:GuideImageWin = null;
         var _loc4_:GuideGirlTips = null;
         var _loc5_:GuideArrow = null;
         var _loc6_:GuideNewHero = null;
         var _loc7_:GuideUsePetEgg = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.GUIDE_OPENWINDOW:
               _loc3_ = new GuideImageWin(_loc2_);
               PopUpCenter.addPopUp(Guid.getUID(),_loc3_,true,true);
               break;
            case NoticeConst.GUIDE_GIRLTIPS:
               _loc4_ = new GuideGirlTips(int(_loc2_));
               _loc4_.x = (Core.stgW - _loc4_.width) / 2;
               _loc4_.y = (Core.stgH - _loc4_.height) / 2 + 200;
               Core.guideView.addChild(_loc4_);
               break;
            case NoticeConst.GUIDE_ARROW:
               if(this.moduel[_loc2_[1]] == undefined)
               {
                  this.moduel[_loc2_[1]] = [];
               }
               _loc5_ = new GuideArrow();
               this.moduel[_loc2_[1]].push(_loc5_);
               _loc5_.showArrow(_loc2_[0],_loc2_[2],_loc2_[3][0],_loc2_[3][1]);
               _loc2_[1].addChild(_loc5_);
               break;
            case NoticeConst.GUIDE_NEW_HERO:
               _loc6_ = new GuideNewHero();
               _loc6_.setData(int(_loc2_));
               _loc6_.x = Core.stgW - 380;
               _loc6_.y = Core.stgH - 220;
               PopUpCenter.addPopUp(Guid.getUID(),_loc6_,false,true);
               break;
            case NoticeConst.GUIDE_USE_PETEGG:
               _loc7_ = new GuideUsePetEgg();
               _loc7_.setData(int(_loc2_));
               _loc7_.x = Core.stgW - 380;
               _loc7_.y = Core.stgH - 220;
               PopUpCenter.addPopUp(Guid.getUID(),_loc7_,false,true);
               break;
            case NoticeConst.GUIDE_REMOVEBYMODULE:
               if(this.moduel[_loc2_] != undefined)
               {
                  _loc8_ = int(this.moduel[_loc2_].length);
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_)
                  {
                     this.moduel[_loc2_][0].dispose();
                     if(this.moduel[_loc2_][0].parent != null)
                     {
                        _loc2_.removeChild(this.moduel[_loc2_][0]);
                     }
                     this.moduel[_loc2_].shift();
                     _loc9_ += 1;
                  }
                  delete this.moduel[_loc2_];
               }
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
   }
}

