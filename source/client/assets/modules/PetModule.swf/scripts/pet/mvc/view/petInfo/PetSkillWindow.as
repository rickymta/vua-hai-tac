package pet.mvc.view.petInfo
{
   import game.data.pet.PetData;
   import game.data.pet.PetSkillData;
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mc.SkillSlot;
   import util.Globalization;
   
   public class PetSkillWindow extends PopUpWindow
   {
      
      public static const NAME:String = "PetSkillWindow";
      
      public var box:UIBox;
      
      public function PetSkillWindow()
      {
         super(243,204);
         title = Globalization.getString("deputyPet.41");
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc1_.x = 10;
         _loc1_.y = 33;
         _loc1_.setSize(224,155);
         addChild(_loc1_);
         this.box = new UIBox();
         this.box.x = 20;
         this.box.y = 40;
         this.box.lineMaxChildrenNumber = 6;
         this.box.rowMaxChildrenNumber = 4;
         this.box.rowSpace = 4;
         this.box.lineSpace = 6;
         addChild(this.box);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SkillSlot = null;
         var _loc2_:PetData = param1 as PetData;
         if(param1.canLearnSkills)
         {
            _loc3_ = int(_loc2_.canLearnSkills.length);
            _loc4_ = 0;
            while(_loc4_ < 24)
            {
               if(_loc2_.canLearnSkills[_loc4_])
               {
                  _loc5_ = new SkillSlot();
                  _loc5_.setData(new PetSkillData({
                     "id":_loc2_.canLearnSkills[_loc4_],
                     "lv":1
                  }));
                  this.box.addChild(_loc5_);
               }
               else
               {
                  _loc5_ = new SkillSlot();
                  _loc5_.setData(null);
                  this.box.addChild(_loc5_);
               }
               _loc4_++;
            }
         }
      }
   }
}

