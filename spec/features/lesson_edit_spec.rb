require 'rails_helper'

RSpec.feature "LessonsManagement", type: :feature do
  let(:professor) { create(:user, role: :educator, confirmed_at: Time.current) }
  let(:student) { create(:user, role: :student, confirmed_at: Time.current) }
  let!(:course) { create(:course, name: "Corso di Test") }

  scenario "Professore carica una lezione", js: true do
    
    visit login_path
    fill_in "Email", with: professor.email
    fill_in "Password", with: professor.password
    click_on "Sign In"
    
    visit course_path(course)
    sleep 1 # Attendi il caricamento della pagina
    #save_and_open_page
    expect(page).to have_link("Insert Lesson")
    
    lesson = create(:lesson, course: course, title: "Lezione 1", content: fixture_file_upload("spec/fixtures/files/sample.pdf"))
    visit course_path(course)
    expect(page).to have_content("Lezione 1")
    
  end

  scenario "studente carica una lezione", js: true do
    visit login_path
    
    fill_in "Email", with: student.email
    fill_in "Password", with: student.password
    click_on "Login"
    visit course_path(course)
    sleep 1 # Attendi il caricamento della pagina
    #save_and_open_page
    expect(page).not_to have_link("Insert Lesson")
    
  end

  scenario "Studente vede le lezioni e può scaricarle" do
    
    lesson = create(:lesson, course: course, title: "Lezione 1", content: fixture_file_upload("spec/fixtures/files/sample.pdf"))
    visit login_path
    fill_in "Email", with: student.email
    fill_in "Password", with: student.password
    click_on "Sign In"

    visit course_path(course)
    sleep 1 # Attendi il caricamento della pagina
    #save_and_open_page
    expect(page).to have_content("Lezione 1")
    expect(page).to have_link("sample.pdf") # Non possiamo testare il download vero, ma confermiamo che il link esiste
    click_on "sample.pdf"
  
  end

  scenario "Studente non può modificare o cancellare le lezioni" do
    lesson = create(:lesson, course: course, title: "Lezione 1", content: fixture_file_upload("spec/fixtures/files/sample.pdf"))

    visit login_path
    fill_in "Email", with: student.email
    fill_in "Password", with: student.password
    click_on "Sign In"
    visit course_path(course)
    sleep 1 # Attendi il caricamento della pagina

    expect(page).not_to have_link("Update Lesson")
  end

  scenario "Professore modifica una lezione esistente" do
    lesson = create(:lesson, course: course, title: "Lezione 1", content: fixture_file_upload("spec/fixtures/files/sample.pdf"))

    visit login_path
    fill_in "Email", with: professor.email
    fill_in "Password", with: professor.password
    click_on "Sign In"

    visit course_path(course)
    visit edit_course_lesson_path(course, lesson)
    #save_and_open_page
    fill_in "Title", with: "Lezione 1 aggiornata"
    sleep 1
    click_on "Go"
    visit course_path(course)
    expect(page).to have_content("Lezione 1 aggiornata")
  end

  scenario "Professore cancella una lezione" do
    lesson = create(:lesson, course: course, title: "Lezione da cancellare", content: fixture_file_upload("spec/fixtures/files/sample.pdf"))

    visit login_path
    fill_in "Email", with: professor.email
    fill_in "Password", with: professor.password
    click_on "Sign In"

    visit course_path(course)
    visit edit_course_lesson_path(course, lesson)
    #save_and_open_page  
    click_on "Delete Lesson"
        
    visit course_path(course)
    expect(page).not_to have_content("Lezione da cancellare")
  end

end
